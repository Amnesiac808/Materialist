-- The mailer: at the mailbox, fills a mail to one of your characters with
-- the items marked for them, and you press Send. Addons may fill in the
-- recipient and attach items, but sending is left to your own click.
--
-- Who gets what: items marked Mail go to the character that wants them (one
-- that needs it before one that only keeps it); if you've named a bank alt,
-- the verdicts you've chosen (Keep by default) go there; and if you've named
-- a character for unbound gear (an enchanter, say), your green-or-better
-- weapons and armour that aren't soulbound go there.

local MAX_ATTACHMENTS = _G.ATTACHMENTS_MAX_SEND or 12
local STEP = 0.15

local filling = false

local function S()
	return MaterialistDB.settings
end

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

-- The Send Mail tab keeps its own "shown" flag after the mailbox closes, so
-- the mailbox itself has to be open too (MAIL_SHOW / MAIL_CLOSED).
local function SendFrameOpen()
	return Materialist.mailOpen
		and _G.SendMailFrame ~= nil
		and SendMailFrame:IsShown()
		and (_G.MailFrame == nil or MailFrame:IsShown())
end

-- On Forever the mailbox wants "First Surname". A name saved or typed
-- without the surname still counts as this character if the first name
-- matches.
local function IsMe(name)
	local me = Materialist.PlayerName()
	if not me then
		return false
	end
	name, me = name:lower(), me:lower()
	return name == me or (not Materialist.HasSurname(name) and name == Materialist.FirstName(me))
end

-- A bank alt typed as just a first name: if exactly one of your characters
-- Materialist knows has that first name, its full name is used.
local function FullNameFor(name)
	if Materialist.HasSurname(name) then
		return name
	end
	local found
	for _, source in ipairs({ MaterialistDB.chars, MaterialistDB.alts }) do
		for _, c in pairs(source) do
			local full = c.name
			if full and Materialist.HasSurname(full) and Materialist.FirstName(full):lower() == name:lower() then
				if found and found ~= full then
					return name
				end
				found = full
			end
		end
	end
	return found or name
end

local function TargetFor(status, entry)
	if status == "alt" and entry and entry.alts then
		local best
		for _, alt in ipairs(entry.alts) do
			if alt.need then
				best = alt
				break
			end
			best = best or alt
		end
		return best and best.name
	end
	local bank = S().bankAlt
	if bank and bank ~= "" and S().bankAltSends[status] then
		return FullNameFor(bank)
	end
end

-- Bind on Equip gear nobody has worn yet: weapons and armour, green or
-- better, not soulbound. Item class and quality numbers as the game has them.
local WEAPON, ARMOR, UNCOMMON = 2, 4, 2
local GetItemInfoInstant = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
local GetQuality = C_Item and C_Item.GetItemQualityByID

local function IsUnboundGear(info)
	if info.isBound or not GetItemInfoInstant then
		return false
	end
	local quality = tonumber(info.quality)
	if not quality and GetQuality then
		local ok, q = pcall(GetQuality, info.itemID)
		quality = ok and tonumber(q) or nil
	end
	if not quality or quality < UNCOMMON then
		return false
	end
	local ok, _, _, _, _, _, classID = pcall(GetItemInfoInstant, info.itemID)
	return ok and (classID == WEAPON or classID == ARMOR)
end

-- The character unbound gear goes to, if you've named one. An item another
-- character wants, or one you've set a verdict for yourself, goes by that.
local function GearTarget(info, status)
	local to = S().gearTo
	if not to or to == "" or status == "alt" or status == "needed" or MaterialistDB.overrides[info.itemID] then
		return nil
	end
	return IsUnboundGear(info) and FullNameFor(to) or nil
end

-- Every character you have items for, each with the bag stacks to attach.
-- Unbound gear is a target of its own (gear = true), so it gets its own
-- button even when it goes to a character that's sent other items too.
-- Soulbound, locked and hidden items are left out. The order is fixed, by
-- name with gear last, so buttons don't swap places as their counts change.
function Materialist.MailTargets()
	local byName, list = {}, {}
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID and not info.isBound and not info.isLocked and not Materialist.IsHidden(info.itemID) then
				local status, entry = Materialist.GetItemStatus(info.itemID)
				local gearTo = GearTarget(info, status)
				local name = gearTo or (status and TargetFor(status, entry))
				if name and not IsMe(name) then
					local key = name:lower() .. (gearTo and "\0gear" or "")
					local target = byName[key]
					if not target then
						target = { name = name, gear = gearTo ~= nil, stacks = {} }
						byName[key] = target
						list[#list + 1] = target
					end
					target.stacks[#target.stacks + 1] = { bag = bag, slot = slot, itemID = info.itemID, link = info.hyperlink }
				end
			end
		end
	end
	table.sort(list, function(a, b)
		if a.gear ~= b.gear then
			return not a.gear
		end
		return a.name:lower() < b.name:lower()
	end)
	return list
end

local function UsedAttachments()
	local used = 0
	for i = 1, MAX_ATTACHMENTS do
		if GetSendMailItem(i) then
			used = used + 1
		end
	end
	return used
end

function Materialist:FillMail(target)
	if filling or not target then
		return
	end
	if InCombatLockdown() then
		Say("can't fill a mail during combat.")
		return
	end
	if not SendFrameOpen() then
		Say("open the Send Mail tab at the mailbox first.")
		return
	end
	local box = _G.SendMailNameEditBox
	local current = box and box:GetText() or ""
	local used = UsedAttachments()
	if used > 0 and current:lower() ~= target.name:lower() then
		Say(("the mail you're writing already has items for %s. Send or clear it first."):format(
			current ~= "" and current or "someone else"
		))
		return
	end
	local room = MAX_ATTACHMENTS - used
	if room <= 0 then
		Say("this mail is full. Press Send, then click again.")
		return
	end
	if box then
		pcall(box.SetText, box, target.name)
	end

	local queue = {}
	for i = 1, math.min(room, #target.stacks) do
		queue[i] = target.stacks[i]
	end
	local i = 0
	filling = true

	-- why: what stopped it, if anything did. What was attached is counted in
	-- the mail itself, as the game can turn an item down.
	local function Finish(why)
		filling = false
		local attached = math.max(0, UsedAttachments() - used)
		local stacks = ("%d stack%s"):format(attached, attached == 1 and "" or "s")
		if why then
			Say(("stopped after %s: %s."):format(stacks, why))
		elseif attached == 0 then
			Say(("the game didn't take any of the items for %s. Things that are soulbound, or in use somewhere else, can't be mailed."):format(target.name))
		else
			local refused, left = #queue - attached, #target.stacks - #queue
			local more = refused > 0 and (" The game didn't take %d more: soulbound, or in use somewhere else."):format(refused) or ""
			if left > 0 then
				more = more .. (" %d more left: send this one, then click again."):format(left)
			end
			Say(("attached %s for %s. Press Send.%s"):format(stacks, target.name, more))
		end
		Materialist:RefreshListPanel()
	end

	local function Step()
		i = i + 1
		-- Checked before every item: with the mail window gone, "using" an
		-- item would use it for real (eat it, equip it) instead of attaching.
		-- After the last one too, so what was attached can still be counted.
		if not SendFrameOpen() then
			filling = false
			Say("stopped: the mail window closed.")
			Materialist:RefreshListPanel()
			return
		end
		local stack = queue[i]
		if not stack then
			Finish()
			return
		elseif InCombatLockdown() then
			Finish("combat started")
			return
		elseif CursorHasItem() then
			Finish("you picked up an item")
			return
		end
		local info = C_Container.GetContainerItemInfo(stack.bag, stack.slot)
		if info and info.itemID == stack.itemID and not info.isLocked then
			C_Container.UseContainerItem(stack.bag, stack.slot)
		end
		C_Timer.After(STEP, Step)
	end
	Step()
end
