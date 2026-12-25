-- With the autoOpenContainers setting on, clams and anything else that says
-- <Right Click to Open> are opened when they reach your bags, one at a time.
-- Only while you're free: not in combat, dead, casting (using an item cancels
-- the cast) or aiming a spell (it would land on the item), and not with a loot
-- window up or at a vendor, mailbox, bank, auction house or trade window,
-- where using an item sells, attaches, stores or offers it instead. It picks
-- up again once that's over. Gift-wrapped items stay shut, and so does anything
-- a quest in your log asks for as it is (ten Soft-shelled Clams, say).
-- Materialist stands aside while EllesmereUI's own Auto Open Containers is on,
-- so nothing is opened twice.

local LAND = 0.6 -- seconds for an open to land before looking again

local openable = {} -- itemID -> true or false, once its tooltip has said
local tries = {} -- itemID -> times using it did nothing
local failed = {} -- itemID -> true: it wouldn't open, so it's left alone until you log in again
local full = {} -- itemID -> free bag slots when its loot last didn't fit
local pending -- the open in flight: { bag, slot, itemID, count, looted }
local lootOpen = false
local scheduled = false

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

-- EllesmereUI's QoL module has the same option.
function Materialist.EllesmereOpensContainers()
	local db = _G.EllesmereUIDB
	if not (type(db) == "table" and db.autoOpenContainers == true) then
		return false
	end
	local addons = _G.C_AddOns
	if addons and addons.IsAddOnLoaded then
		return addons.IsAddOnLoaded("EllesmereUIQoL") and true or false
	end
	return true
end

local function Enabled()
	return MaterialistDB
		and MaterialistDB.settings
		and MaterialistDB.settings.autoOpenContainers
		and not Materialist.EllesmereOpensContainers()
end

-- The "<Gift from X>" line, as a pattern.
local WRAPPED
if type(_G.ITEM_WRAPPED_BY) == "string" then
	WRAPPED = _G.ITEM_WRAPPED_BY
		:gsub("|c%x%x%x%x%x%x%x%x", "")
		:gsub("|r", "")
		:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%0")
		:gsub("%%%%s", ".+")
end

local function Openable(itemID, bag, slot, info)
	local known = openable[itemID]
	if known ~= nil then
		return known
	end
	local tips = _G.C_TooltipInfo
	if not (tips and tips.GetBagItem and _G.ITEM_OPENABLE) then
		-- No tooltip to read: go by the bag's own flag.
		return info.hasLoot and true or false
	end
	local ok, data = pcall(tips.GetBagItem, bag, slot)
	if not (ok and type(data) == "table" and type(data.lines) == "table" and #data.lines > 0) then
		return info.hasLoot and true or false
	end
	local open, wrapped, locked = false, false, false
	for _, line in ipairs(data.lines) do
		local text = line.leftText
		if type(text) == "string" then
			-- Colour codes can wrap it.
			if text:find(_G.ITEM_OPENABLE, 1, true) then
				open = true
			elseif _G.LOCKED and text:find(_G.LOCKED, 1, true) then
				locked = true
			elseif WRAPPED and text:find(WRAPPED) then
				wrapped = true
			end
		end
	end
	if not open then
		-- A locked box opens once it's picked, and an item whose details
		-- haven't arrived yet has a bare tooltip: both are asked again later.
		local cached = _G.C_Item and _G.C_Item.IsItemDataCachedByID
		if locked or (cached and not cached(itemID)) then
			return false
		end
	end
	openable[itemID] = open and not wrapped
	return openable[itemID]
end

-- A quest in your log asks for it, unopened.
local function QuestWants(itemID)
	return Materialist.QuestWants ~= nil and Materialist.QuestWants(itemID) ~= nil
end

local function FreeSlots()
	local n = 0
	for _, bag in ipairs((Materialist.Containers())) do
		local free = C_Container.GetContainerNumFreeSlots and C_Container.GetContainerNumFreeSlots(bag)
		n = n + (free or 0)
	end
	return n
end

local function Casting()
	return (_G.UnitCastingInfo and _G.UnitCastingInfo("player")) or (_G.UnitChannelInfo and _G.UnitChannelInfo("player"))
end

-- Windows where using an item sells it, attaches it, stores it or offers it.
local WINDOWS = {
	{ "MerchantFrame", "a vendor's window is open" },
	{ "MailFrame", "the mailbox is open" },
	{ "BankFrame", "the bank is open" },
	{ "AuctionHouseFrame", "the auction house is open" },
	{ "TradeFrame", "a trade window is open" },
	{ "GuildBankFrame", "the guild bank is open" },
	{ "LootFrame", "a loot window is open" },
}
-- The same, as the game tracks them, in case another addon draws the window.
local NPCS = {
	{ "Merchant", "you're talking to a vendor" },
	{ "MailInfo", "you're at a mailbox" },
	{ "Banker", "you're at the bank" },
	{ "CharacterBanker", "you're at the bank" },
	{ "AccountBanker", "you're at the bank" },
	{ "Auctioneer", "you're at the auction house" },
	{ "GuildBanker", "you're at the guild bank" },
	{ "TradePartner", "you're trading" },
}

-- Why opening has to wait, or nil.
local function Waiting()
	if InCombatLockdown() then
		return "you're in combat"
	elseif _G.UnitIsDeadOrGhost and _G.UnitIsDeadOrGhost("player") then
		return "you're dead"
	elseif Casting() then
		return "you're casting"
	elseif _G.SpellIsTargeting and _G.SpellIsTargeting() then
		return "a spell is waiting for a target"
	elseif CursorHasItem() then
		return "you're holding an item"
	elseif lootOpen then
		return "a loot window is open"
	elseif Materialist.merchantOpen or (Materialist.IsSelling and Materialist.IsSelling()) then
		return "you're at a vendor"
	end
	for _, w in ipairs(WINDOWS) do
		local frame = _G[w[1]]
		if type(frame) == "table" and frame.IsShown and frame:IsShown() then
			return w[2]
		end
	end
	local pim, kinds = _G.C_PlayerInteractionManager, Enum and Enum.PlayerInteractionType
	if pim and pim.IsInteractingWithNpcOfType and kinds then
		for _, n in ipairs(NPCS) do
			if kinds[n[1]] then
				local ok, yes = pcall(pim.IsInteractingWithNpcOfType, kinds[n[1]])
				if ok and yes then
					return n[2]
				end
			end
		end
	end
end

local Scan

local function ScanSoon(delay)
	if scheduled or not Enabled() then
		return
	end
	scheduled = true
	C_Timer.After(delay or 0.2, function()
		scheduled = false
		Scan()
	end)
end

local function StillThere(p)
	local info = C_Container.GetContainerItemInfo(p.bag, p.slot)
	if info and info.itemID == p.itemID and (info.stackCount or 1) >= p.count then
		return info
	end
end

-- A moment after using it. If it brought up a loot window, LOOT_CLOSED
-- finishes instead.
local function Landed(p)
	if pending ~= p or p.looted or lootOpen then
		return
	end
	pending = nil
	local info = StillThere(p)
	if not info then
		tries[p.itemID] = nil
		full[p.itemID] = nil
		ScanSoon()
	elseif info.isLocked or Casting() then
		ScanSoon(LAND)
	else
		-- Nothing happened. Twice, and it's left alone.
		tries[p.itemID] = (tries[p.itemID] or 0) + 1
		if tries[p.itemID] >= 2 then
			failed[p.itemID] = true
			Say(("%s didn't open, so it's left alone until you log in again."):format(info.hyperlink or "A container"))
		end
		ScanSoon(1.5)
	end
end

local function LootClosed()
	lootOpen = false
	local p = pending
	if not p then
		ScanSoon(LAND)
		return
	end
	C_Timer.After(LAND, function()
		if pending ~= p then
			return
		end
		pending = nil
		local info = StillThere(p)
		if info then
			-- What was in it didn't fit. It's tried again when there's more room.
			if not full[p.itemID] then
				Say(("%s has loot that didn't fit in your bags. It's opened again when you have more room."):format(
					info.hyperlink or "A container"
				))
			end
			full[p.itemID] = FreeSlots()
		else
			full[p.itemID] = nil
		end
		ScanSoon()
	end)
end

Scan = function()
	if pending or not Enabled() or Waiting() then
		return
	end
	local free
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			local id = info and info.itemID
			if id and not info.isLocked and not failed[id] and Openable(id, bag, slot, info) and not QuestWants(id) then
				free = free or FreeSlots()
				if not full[id] or free > full[id] then
					local p = { bag = bag, slot = slot, itemID = id, count = info.stackCount or 1 }
					pending = p
					C_Container.UseContainerItem(bag, slot)
					C_Timer.After(LAND, function()
						Landed(p)
					end)
					return
				end
			end
		end
	end
end

-- /mats opencheck: whether it's on, what it's waiting for, and what in your
-- bags it would open.
function Materialist.OpenCheck()
	local s = MaterialistDB.settings
	if not s.autoOpenContainers then
		Say("opening containers is off. Turn it on in Options under Containers, or with /mats openon.")
	elseif Materialist.EllesmereOpensContainers() then
		Say("EllesmereUI's Auto Open Containers is on, so EllesmereUI does the opening, not Materialist.")
	else
		local why = Waiting()
		Say(why and ("opening containers is on, but waiting: " .. why .. ".") or "opening containers is on, and nothing is in the way.")
	end
	local seen, any = {}, false
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			local id = info and info.itemID
			if id and not seen[id] then
				seen[id] = true
				local open = Openable(id, bag, slot, info)
				if open or info.hasLoot then
					any = true
					local state = open and QuestWants(id) and "a quest in your log asks for it, so it's left shut"
						or failed[id] and "didn't open when tried, so it's left alone until you log in again"
						or full[id] and "waiting for room in your bags for what's inside"
						or open and "opens"
						or "its tooltip doesn't say " .. (_G.ITEM_OPENABLE or "<Right Click to Open>") .. ", so it's left shut"
					print(("    %s: %s."):format(info.hyperlink or ("item " .. id), state))
				end
			end
		end
	end
	if not any then
		print("    Nothing in your bags says " .. (_G.ITEM_OPENABLE or "<Right Click to Open>") .. ".")
	end
end

-- Turning the setting on opens what's already in your bags.
local settingsChanged = Materialist.SettingsChanged
function Materialist:SettingsChanged(...)
	settingsChanged(self, ...)
	ScanSoon()
end

local RESUME = {
	PLAYER_REGEN_ENABLED = 0.2,
	PLAYER_ALIVE = 0.2,
	PLAYER_UNGHOST = 0.2,
	UNIT_SPELLCAST_STOP = 0.2,
	UNIT_SPELLCAST_CHANNEL_STOP = 0.2,
	UNIT_SPELLCAST_INTERRUPTED = 0.2,
	UNIT_SPELLCAST_FAILED = 0.2,
	UNIT_SPELLCAST_SUCCEEDED = 0.2,
	CURRENT_SPELL_CAST_CHANGED = 0.2,
	BAG_UPDATE_DELAYED = 0.2,
	PLAYER_ENTERING_WORLD = 2,
	-- Windows take a moment to finish closing.
	MERCHANT_CLOSED = LAND,
	MAIL_CLOSED = LAND,
	BANKFRAME_CLOSED = LAND,
	AUCTION_HOUSE_CLOSED = LAND,
	TRADE_CLOSED = LAND,
	GUILDBANKFRAME_CLOSED = LAND,
	PLAYER_INTERACTION_MANAGER_FRAME_HIDE = LAND,
}

local frame = CreateFrame("Frame")
Materialist.Opener = frame
-- Registering an event this client doesn't have errors, so each is tried on
-- its own.
for event in pairs(RESUME) do
	if event:find("^UNIT_") and frame.RegisterUnitEvent then
		pcall(frame.RegisterUnitEvent, frame, event, "player")
	else
		pcall(frame.RegisterEvent, frame, event)
	end
end
pcall(frame.RegisterEvent, frame, "LOOT_OPENED")
pcall(frame.RegisterEvent, frame, "LOOT_CLOSED")
frame:SetScript("OnEvent", function(_, event, unit)
	if event == "LOOT_OPENED" then
		lootOpen = true
		if pending then
			pending.looted = true
		end
	elseif event == "LOOT_CLOSED" then
		LootClosed()
	elseif event:find("^UNIT_") and unit ~= "player" then
		return
	else
		ScanSoon(RESUME[event])
	end
end)
