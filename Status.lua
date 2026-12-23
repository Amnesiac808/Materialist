-- Turns the saved recipe data into a verdict per item, applying the current
-- settings, untrained-category exclusions and your own overrides at lookup
-- time. Verdicts:
--   "needed" -- a recipe you know still gives skill-ups from it, or it's a
--               tool one of your professions needs in your bags
--   "keep"   -- nothing you know needs it, but an untrained recipe does
--   "safe"   -- your recipes use it, but none can give a skill-up any more
--   "unused" -- a trade good none of your professions use at all
--   "alt"    -- not needed here, but another of your characters (one you can
--               mail) needs or keeps it
--   "questdone" -- a quest item, and you've completed every quest it's for
--   "questold"  -- a quest item that isn't for any quest you have now
--   nil      -- no verdict (not a material, unclear data, maxed profession)

local GATHERING = { [182] = true, [393] = true, [356] = true, [794] = true }
local TRADE_GOODS = 7
local CONSUMABLE, FOOD_AND_DRINK = 0, 5
-- Weapons, armor, recipes and quest items are never treated as materials.
local NOT_MATERIALS = { [2] = true, [4] = true, [9] = true, [12] = true }

-- Tools a recipe needs in your bags but never uses up, so they never show up
-- as ingredients: item ID -> the profession that needs them.
local TOOLS = {
	[6218] = 333, -- Runed Copper Rod
	[6339] = 333, -- Runed Silver Rod
	[11130] = 333, -- Runed Golden Rod
	[11145] = 333, -- Runed Truesilver Rod
	[16207] = 333, -- Runed Arcanite Rod
	[6219] = 202, -- Arclight Spanner
	[10498] = 202, -- Gyromatic Micro-Adjustor
	[9149] = 171, -- Philosopher's Stone
}

local index, allScanned
local profNames, profIcons = {}, {}
local toolEntries = {}
local classCache = {}

-- One symbol per verdict, shared by bag slots, the list and tooltips. Icons
-- rather than colours: item quality already owns border colours (grey, white,
-- green, blue, purple, orange) and gold is used for quest items and "new".
-- Needed items get the icon of the profession that needs them.
local COIN = "Interface\\MoneyFrame\\UI-GoldIcon"
local WATCH = "Interface\\Icons\\INV_Misc_PocketWatch_01"
local ANY_PROFESSION = "Interface\\Icons\\INV_Misc_Gear_01"
local LETTER = "Interface\\Icons\\INV_Letter_15"
Materialist.STATUS_ICON = {
	safe = { path = COIN },
	unused = { path = COIN },
	-- Sells for more at a vendor than on the auction house (Prices.lua).
	vendor = { path = "Interface\\GossipFrame\\VendorGossipIcon" },
	keep = { path = WATCH, crop = true },
	alt = { path = LETTER, crop = true },
	questdone = { path = "Interface\\RaidFrame\\ReadyCheck-NotReady" },
	questold = { path = "Interface\\RaidFrame\\ReadyCheck-Waiting" },
}
local professionIcons = {}

function Materialist.IconFor(status, entry)
	if status ~= "needed" then
		return Materialist.STATUS_ICON[status]
	end
	if not MaterialistDB.settings.markNeeded then
		return nil
	end
	local key = entry and (entry.k or (entry.need and entry.need[1] and entry.need[1].k))
	local path = key and profIcons[key] or ANY_PROFESSION
	local icon = professionIcons[path]
	if not icon then
		icon = { path = path, crop = true }
		professionIcons[path] = icon
	end
	return icon
end

-- "|T...|t" markup for a verdict's icon; size 0 means the font's height.
function Materialist.InlineIcon(status, size, entry)
	local icon = Materialist.IconFor(status, entry)
	if not icon then
		return ""
	end
	size = size or 0
	if icon.crop then
		return ("|T%s:%d:%d:0:0:64:64:5:59:5:59|t"):format(icon.path, size, size)
	end
	return ("|T%s:%d:%d|t"):format(icon.path, size, size)
end

function Materialist.Invalidate()
	index = nil
end

local function Settings()
	return MaterialistDB.settings
end

-- Bag and bank container numbers differ between game versions (bank bags,
-- bank tabs, reagent bank), so they're taken from the names in
-- Enum.BagIndex, as AuctionMaster does: anything named "bank" is the bank.
-- The account-wide bank and the keyring are left out.
local bagIndexes, bankIndexes

function Materialist.Containers()
	if not bagIndexes then
		bagIndexes, bankIndexes = {}, {}
		local seen = {}
		for name, index in pairs(Enum.BagIndex or {}) do
			local lower = name:lower()
			if not seen[index] and not lower:find("^account") and not lower:find("^keyring") then
				seen[index] = true
				table.insert(lower:find("bank") and bankIndexes or bagIndexes, index)
			end
		end
		if #bagIndexes == 0 then
			bagIndexes = { 0, 1, 2, 3, 4 }
		end
		table.sort(bagIndexes)
		table.sort(bankIndexes)
	end
	return bagIndexes, bankIndexes
end

----------------------------------------------------------------------------
-- Quest items. One that starts a quest you've already completed is done
-- with, and so is one whose quests (Quests.lua knows most of them) you've all
-- completed. Any other quest item that isn't for a quest you have now, going
-- by that list and by what your log mentions by name, is flagged more
-- cautiously: it can be for a quest you haven't started, or one that uses an
-- item without naming it.
----------------------------------------------------------------------------
local questItems = {} -- item ID -> quest ID it starts (or false), from your bags
local questText -- every quest in your log, lower case; nil until it's been read
local questVerdicts = {}
local QUEST_ENTRY = {}

function Materialist.ReadQuestLog()
	if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
		return
	end
	local ok, n = pcall(C_QuestLog.GetNumQuestLogEntries)
	if not ok or type(n) ~= "number" then
		return
	end
	local parts, quests = {}, {}
	for i = 1, n do
		local okInfo, info = pcall(C_QuestLog.GetInfo, i)
		if okInfo and type(info) == "table" and not info.isHeader and info.questID then
			local quest = { id = info.questID, title = info.title, index = i }
			quests[#quests + 1] = quest
			parts[#parts + 1] = info.title or ""
			if GetQuestLogQuestText then
				local okText, description, objectives = pcall(GetQuestLogQuestText, i)
				if okText then
					parts[#parts + 1] = description or ""
					parts[#parts + 1] = objectives or ""
				end
			end
			if C_QuestLog.GetQuestObjectives then
				local okObj, list = pcall(C_QuestLog.GetQuestObjectives, info.questID)
				quest.objectives = okObj and list or {}
				for _, objective in ipairs(quest.objectives) do
					parts[#parts + 1] = objective.text or ""
				end
			end
		end
	end
	questText = table.concat(parts, "\n"):lower()
	questVerdicts = {}
	if Materialist.SetQuestLog then
		Materialist.SetQuestLog(quests)
		for itemID, startsQuest in pairs(questItems) do
			Materialist.LearnQuestItem(itemID, startsQuest)
		end
	end
end

-- Whether the game itself calls something in your bags a quest item.
function Materialist.IsQuestItem(itemID)
	return questItems[itemID] ~= nil
end

function Materialist.ReadQuestItems()
	questItems = {}
	questVerdicts = {}
	if not C_Container.GetContainerItemQuestInfo then
		return
	end
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local ok, quest = pcall(C_Container.GetContainerItemQuestInfo, bag, slot)
			if ok and quest and (quest.isQuestItem or quest.questID) then
				local info = C_Container.GetContainerItemInfo(bag, slot)
				if info and info.itemID then
					questItems[info.itemID] = quest.questID or false
					if Materialist.LearnQuestItem then
						Materialist.LearnQuestItem(info.itemID, quest.questID)
					end
				end
			end
		end
	end
end

local function QuestVerdict(itemID)
	local startsQuest = questItems[itemID]
	if startsQuest == nil or not Settings().markQuestItems then
		return nil
	end
	local verdict = questVerdicts[itemID]
	if verdict == nil then
		verdict = false
		local use = Materialist.QuestUse and Materialist.QuestUse(itemID)
		if use == "now" then
			verdict = false
		elseif startsQuest then
			local isDone = C_QuestLog.IsQuestFlaggedCompleted
			if use ~= "later" and isDone and isDone(startsQuest) then
				verdict = "questdone"
			end
		elseif use == "done" then
			verdict = "questdone"
		elseif questText then
			local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(itemID)
			if name and name ~= "" and not questText:find(name:lower(), 1, true) then
				verdict = "questold"
			end
		end
		questVerdicts[itemID] = verdict
	end
	return verdict or nil
end

-- Your crafting professions (gathering ones have nothing to scan), with
-- whether each has been scanned. Also lists anything scanned that
-- GetProfessions didn't report, so no saved profession goes missing.
function Materialist.GetCraftingProfessions()
	local list, seen = {}, {}
	local saved = Materialist.Professions()
	local cap = tonumber(Settings().maxSkill) or 300
	local known = GetProfessions ~= nil and GetProfessionInfo ~= nil
	if known then
		local profs = { GetProfessions() }
		for i = 1, 8 do
			local idx = profs[i]
			if idx then
				local ok, name, icon, rank, maxRank, _, _, skillLine = pcall(GetProfessionInfo, idx)
				if ok and skillLine and not GATHERING[skillLine] then
					local key = tostring(skillLine)
					local data = saved[key]
					seen[key] = true
					list[#list + 1] = {
						key = key,
						skillLine = skillLine,
						name = name,
						icon = icon,
						rank = rank,
						maxRank = maxRank,
						maxed = rank ~= nil and rank >= cap,
						scanned = data ~= nil and data.recipes ~= nil,
					}
				end
			end
		end
	end
	for key, data in pairs(saved) do
		if not seen[key] and data.recipes then
			list[#list + 1] = {
				key = key,
				skillLine = tonumber(key),
				name = data.name,
				rank = data.skill,
				maxRank = data.maxSkill,
				maxed = data.skill ~= nil and data.skill >= cap,
				scanned = true,
			}
		end
	end
	table.sort(list, function(a, b)
		return (a.name or "") < (b.name or "")
	end)
	return list, known
end

local function ItemClass(itemID)
	local c = classCache[itemID]
	if not c then
		local getInstant = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
		local classID, subClassID
		if getInstant then
			local ok, _, _, _, _, _, cls, sub = pcall(getInstant, itemID)
			if ok then
				classID, subClassID = cls, sub
			end
		end
		c = { classID, subClassID }
		if classID then
			classCache[itemID] = c
		end
	end
	return c[1], c[2]
end

-- Raw fish and meat are "Food & Drink" consumables but genuine cooking
-- materials, so they stay in; potions, elixirs and the like don't.
local function IsMaterial(itemID)
	local classID, subClassID = ItemClass(itemID)
	if classID == nil then
		return true
	end
	if NOT_MATERIALS[classID] then
		return false
	end
	if classID == CONSUMABLE and subClassID ~= FOOD_AND_DRINK then
		return false
	end
	return true
end

local function ByName(a, b)
	return (a.n or "") < (b.n or "")
end

-- Whether a recipe can still give a skill-up at this rank. The game says every
-- untrained recipe can, even ones you've long outlevelled, so where it reports
-- the skill a recipe goes grey at, that decides instead -- and it keeps learned
-- recipes current as your skill rises, without waiting for a rescan.
local function SkillUp(rec, rank)
	if rec.t and rank then
		if rank >= rec.t then
			return false
		end
		if not rec.l then
			return true
		end
	end
	return rec.s
end

local function IsSoD(category)
	return category ~= nil and category:upper():find("SEASON OF DISCOVERY", 1, true) ~= nil
end

-- Too far off to hold materials for yet. The game doesn't say what skill a
-- recipe is learned at, only where it goes grey, so the horizon is measured
-- against that.
local function BeyondHorizon(rec, rank, s)
	local horizon = tonumber(s.keepHorizon) or 0
	return horizon > 0 and rec.t ~= nil and rank ~= nil and rec.t > rank + horizon
end

local function CurrentRanks()
	local ranks = {}
	for _, p in ipairs((Materialist.GetCraftingProfessions())) do
		ranks[p.key] = p.rank
	end
	return ranks
end

----------------------------------------------------------------------------
-- Other characters. Each character saves, account-wide, which items it needs
-- or keeps; the others read that to say "not needed here, but mail it to X".
-- Characters are keyed by GUID: on Forever the game reports a surname where
-- the realm would usually be, so name-realm strings aren't reliable.
----------------------------------------------------------------------------
local altIndex, altEntries = {}, {}
local BuildIndex -- defined below; the alt lookups build the index on demand

local function NormRealm(realm)
	return (realm or ""):gsub("[%s%-]", ""):lower()
end

local function MyRealm()
	return NormRealm(GetNormalizedRealmName and GetNormalizedRealmName() or (GetRealmName and GetRealmName()))
end

-- Saved whenever this character has a scanned profession, even with nothing
-- on it: up to 1.9.0 an empty list wasn't saved, so a character that stopped
-- needing anything (every profession maxed, say) kept its old list and the
-- others went on marking items Mail for it.
local function SaveSummary()
	local guid = UnitGUID and UnitGUID("player")
	if not guid then
		return
	end
	local items, any = {}, false
	for _, prof in pairs(Materialist.Professions()) do
		if prof.recipes then
			any = true
			break
		end
	end
	for itemID, e in pairs(index) do
		local list = e.need or e.keep
		if list then
			items[itemID] = (e.need and "n" or "k") .. (list[1].p or "")
		end
	end
	for itemID, line in pairs(TOOLS) do
		local key = tostring(line)
		if profNames[key] then
			items[itemID] = "n" .. profNames[key]
			any = true
		end
	end
	if any then
		-- The full "First Surname" is what the mailbox needs. Should the
		-- surname ever come back empty, keep the one already saved.
		local name = Materialist.PlayerName() or UnitName("player")
		local saved = MaterialistDB.alts[guid] and MaterialistDB.alts[guid].name
		if saved and not Materialist.HasSurname(name) and Materialist.FirstName(saved) == name then
			name = saved
		end
		MaterialistDB.alts[guid] = {
			name = name,
			named = true, -- saved with the surname (Materialist 1.6.0 on)
			realm = MyRealm(),
			faction = UnitFactionGroup("player"),
			updated = time(),
			items = items,
		}
	end
end

-- Whether this character can mail one saved with this realm and faction:
-- the same faction, on the same or a connected realm.
local function Mailable()
	local myRealm, myFaction = MyRealm(), UnitFactionGroup("player")
	local connected = {}
	if GetAutoCompleteRealms then
		for _, realm in ipairs(GetAutoCompleteRealms() or {}) do
			connected[NormRealm(realm)] = true
		end
	end
	return function(c)
		return c.faction == myFaction and (c.realm == myRealm or connected[c.realm] == true)
	end
end

-- Only characters you can mail: same faction, same or connected realm.
local function BuildAltIndex(s)
	altIndex, altEntries = {}, {}
	if not s.useAlts then
		return
	end
	local me = UnitGUID and UnitGUID("player")
	local reachable = Mailable()
	for guid, alt in pairs(MaterialistDB.alts) do
		if guid ~= me and reachable(alt) and not s.altsOff[guid] and alt.items then
			for itemID, code in pairs(alt.items) do
				local list = altIndex[itemID]
				if not list then
					list = {}
					altIndex[itemID] = list
				end
				list[#list + 1] = { name = alt.name, need = code:sub(1, 1) == "n", p = code:sub(2) }
			end
		end
	end
end

-- Your other characters that need or keep this item, if any.
function Materialist.AltsFor(itemID)
	if not index then
		BuildIndex()
	end
	return altIndex[itemID]
end

----------------------------------------------------------------------------
-- Your characters: every one you log in on, with professions or without (a
-- bank alt has none), so Options can offer them by name. Each also keeps a
-- count of what's in its bags and, from its last visit, its bank, so
-- tooltips can say what your other characters hold. The bags are counted
-- after login and after every bag change, never as you log out: on WoW
-- Forever they read as empty then.
----------------------------------------------------------------------------
-- nil when the game reports no bag slots at all: the bags can't be read
-- right now, so the last count is kept.
local function CountBags()
	local counts, slots = {}, 0
	for _, bag in ipairs((Materialist.Containers())) do
		local n = C_Container.GetContainerNumSlots(bag) or 0
		slots = slots + n
		for slot = 1, n do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID then
				counts[info.itemID] = (counts[info.itemID] or 0) + (info.stackCount or 1)
			end
		end
	end
	return slots > 0 and counts or nil
end

function Materialist.SaveCharacter()
	local guid = UnitGUID and UnitGUID("player")
	local name = Materialist.PlayerName()
	if not (guid and name and MaterialistDB and MaterialistDB.chars) then
		return
	end
	local c = MaterialistDB.chars[guid] or {}
	-- Should the surname ever come back empty, keep the one already saved.
	if c.name and not Materialist.HasSurname(name) and Materialist.FirstName(c.name) == name then
		name = c.name
	end
	c.name = name
	c.realm = MyRealm()
	c.faction = UnitFactionGroup("player")
	c.seen = time()
	c.bags = CountBags() or c.bags or {}
	local bank = MaterialistCharDB and MaterialistCharDB.bank
	if bank and bank.items then
		local counts = {}
		for itemID, rec in pairs(bank.items) do
			counts[itemID] = rec.c
		end
		c.bank, c.bankAt = counts, bank.at
	end
	MaterialistDB.chars[guid] = c
end

-- Your other characters this one can mail, by name: everyone you've logged
-- in on since 1.14.0, and anyone with professions saved before that.
function Materialist.MailableCharacters()
	local me = UnitGUID and UnitGUID("player")
	local reachable = Mailable()
	local byGUID, list = {}, {}
	for _, source in ipairs({ MaterialistDB.chars or {}, MaterialistDB.alts }) do
		for guid, c in pairs(source) do
			if guid ~= me and not byGUID[guid] and c.name and reachable(c) then
				byGUID[guid] = true
				list[#list + 1] = c.name
			end
		end
	end
	table.sort(list, function(a, b)
		return a:lower() < b:lower()
	end)
	return list
end

-- How many of an item each of your other characters has, most first:
-- { name =, bags =, bank = }.
function Materialist.HeldElsewhere(itemID)
	local me = UnitGUID and UnitGUID("player")
	local list = {}
	for guid, c in pairs(MaterialistDB.chars or {}) do
		if guid ~= me then
			local bags = c.bags and c.bags[itemID] or 0
			local bank = c.bank and c.bank[itemID] or 0
			if bags + bank > 0 then
				list[#list + 1] = { name = c.name or "?", bags = bags, bank = bank }
			end
		end
	end
	table.sort(list, function(a, b)
		local x, y = a.bags + a.bank, b.bags + b.bank
		if x ~= y then
			return x > y
		end
		return a.name < b.name
	end)
	return list
end

-- Every character Materialist has seen except this one, for the Options list.
function Materialist.GetAlts()
	local me = UnitGUID and UnitGUID("player")
	local list = {}
	for guid, alt in pairs(MaterialistDB.alts) do
		if guid ~= me then
			list[#list + 1] = {
				guid = guid,
				name = alt.name,
				named = alt.named,
				realm = alt.realm,
				faction = alt.faction,
				updated = alt.updated,
			}
		end
	end
	table.sort(list, function(a, b)
		return (a.name or "") < (b.name or "")
	end)
	return list
end

local function WithAlts(itemID, status, e)
	if status ~= nil and status ~= "safe" and status ~= "unused" then
		return status, e
	end
	local alts = altIndex[itemID]
	if not alts then
		return status, e
	end
	local entry = altEntries[itemID]
	if not entry then
		entry = { alts = alts }
		altEntries[itemID] = entry
	end
	return "alt", entry
end

-- A profession you've unlearned: its saved recipes would go on deciding
-- verdicts, and the window would offer to open it. Only once the game lists
-- at least one profession, so a login that hasn't loaded them yet can't wipe
-- your scans (AuctionMaster prunes the same way). On Forever the list
-- includes First Aid.
local function ForgetUnlearned()
	if not (GetProfessions and GetProfessionInfo) then
		return
	end
	local profs, current, any = { GetProfessions() }, {}, false
	for i = 1, 8 do
		if profs[i] then
			local ok, _, _, _, _, _, _, skillLine = pcall(GetProfessionInfo, profs[i])
			if ok and skillLine then
				current[tostring(skillLine)] = true
				any = true
			end
		end
	end
	if not any then
		return
	end
	local saved, left = Materialist.Professions(), false
	for key in pairs(saved) do
		if current[key] then
			left = true
		else
			saved[key] = nil
		end
	end
	-- Nothing scanned left: other characters shouldn't keep mailing it items.
	local guid = UnitGUID and UnitGUID("player")
	if not left and guid then
		MaterialistDB.alts[guid] = nil
	end
end

function BuildIndex()
	ForgetUnlearned()
	local s = Settings()
	local cap = tonumber(s.maxSkill) or 300
	local crafting, known = Materialist.GetCraftingProfessions()
	local ranks = {}
	allScanned = known and #crafting > 0
	profNames, profIcons, toolEntries = {}, {}, {}
	for _, p in ipairs(crafting) do
		ranks[p.key] = p.rank
		profNames[p.key] = p.name
		profIcons[p.key] = p.icon
		if not p.scanned then
			allScanned = false
		end
	end

	index = {}
	local producers = {} -- item ID -> recipes you know (or would count) that make it
	for profKey, prof in pairs(Materialist.Professions()) do
		if prof.recipes then
			local rank = ranks[profKey] or prof.skill
			local maxed = s.disableAtMax and rank ~= nil and rank >= cap
			for _, rec in pairs(prof.recipes) do
				local untrainedOff = not rec.l
					and (
						not s.includeUntrained
						or (not s.includeSoD and IsSoD(rec.c))
						or s.excludedCats[profKey .. "|" .. (rec.c or "Other")]
						or BeyondHorizon(rec, rank, s)
					)
				local canSkillUp = SkillUp(rec, rank)
				if rec.o and (rec.l or not untrainedOff) then
					local makers = producers[rec.o]
					if not makers then
						makers = {}
						producers[rec.o] = makers
					end
					makers[#makers + 1] = { rec = rec, p = prof.name, k = profKey }
				end
				for _, itemID in ipairs(rec.r) do
					local e = index[itemID]
					if not e then
						e = {}
						index[itemID] = e
					end
					if maxed then
						e.maxed = true
					elseif untrainedOff then
						e.used = true
					elseif canSkillUp == nil then
						e.unclear = true
					else
						e.used = true
						if canSkillUp then
							local key = rec.l and "need" or "keep"
							e[key] = e[key] or {}
							table.insert(e[key], { p = prof.name, n = rec.n, c = rec.c, k = profKey, t = rec.t })
						end
					end
				end
			end
		end
	end
	-- Intermediates: a recipe that makes something you need passes that need
	-- on to its own ingredients, even when making it gives no skill-up itself
	-- (Mageweave Cloth -> Bolt of Mageweave -> Tuxedo Pants). Ingredients of a
	-- recipe you'd still have to learn are kept rather than needed. Repeated so
	-- longer chains carry through.
	for _ = 1, 4 do
		local added = false
		for output, makers in pairs(producers) do
			local e = index[output]
			local want = e and (e.need and "need" or e.keep and "keep")
			if want then
				local why = e[want][1]
				for _, m in ipairs(makers) do
					local key = (want == "need" and m.rec.l) and "need" or "keep"
					local tag = output .. key
					for _, itemID in ipairs(m.rec.r) do
						local ie = index[itemID]
						if not ie then
							ie = {}
							index[itemID] = ie
						end
						ie.used = true
						ie.via = ie.via or {}
						if not ie.via[tag] then
							ie.via[tag] = true
							ie[key] = ie[key] or {}
							table.insert(ie[key], { p = m.p, n = m.rec.n, k = m.k, via = why.via or why.n })
							added = true
						end
					end
				end
			end
		end
		if not added then
			break
		end
	end

	for _, e in pairs(index) do
		if e.need then
			table.sort(e.need, ByName)
		end
		if e.keep then
			table.sort(e.keep, ByName)
		end
	end
	SaveSummary()
	BuildAltIndex(s)
end

-- Returns verdict, the index entry behind it (for listing reasons), and
-- whether the verdict came from your own override.
function Materialist.GetItemStatus(itemID)
	if not (itemID and MaterialistDB) then
		return nil
	end
	local override = MaterialistDB.overrides[itemID]
	if override == "sell" then
		return "safe", nil, true
	elseif override == "keep" then
		return "keep", nil, true
	end
	local quest = QuestVerdict(itemID)
	if quest then
		return quest, QUEST_ENTRY
	end
	if not index then
		BuildIndex()
	end
	-- A tool counts for as long as you have the profession, maxed or not:
	-- without it in your bags the recipes can't be made at all.
	local toolFor = TOOLS[itemID] and tostring(TOOLS[itemID])
	if toolFor and profNames[toolFor] then
		local tool = toolEntries[toolFor]
		if not tool then
			tool = { tool = profNames[toolFor], k = toolFor }
			toolEntries[toolFor] = tool
		end
		return "needed", tool
	end
	local s = Settings()
	if s.ignoreNonMaterials and not IsMaterial(itemID) then
		return nil
	end
	local e = index[itemID]
	if e then
		if e.need then
			return "needed", e
		elseif e.keep then
			return "keep", e
		elseif e.unclear or not e.used then
			return WithAlts(itemID, nil, e)
		end
		return WithAlts(itemID, "safe", e)
	end
	if s.flagUnused and allScanned and ItemClass(itemID) == TRADE_GOODS then
		return WithAlts(itemID, "unused")
	end
	return WithAlts(itemID, nil)
end

function Materialist.IsHidden(itemID)
	return MaterialistDB ~= nil and MaterialistDB.overrides[itemID] == "hide"
end

function Materialist.SetOverride(itemID, value)
	MaterialistDB.overrides[itemID] = value
	Materialist:SettingsChanged()
end

function Materialist.CountStatuses()
	if not index then
		BuildIndex()
	end
	local counts = { needed = 0, keep = 0, safe = 0, alt = 0 }
	for itemID in pairs(index) do
		local status = Materialist.GetItemStatus(itemID)
		if counts[status] then
			counts[status] = counts[status] + 1
		end
	end
	return counts
end

-- Categories of a profession's untrained recipes that could give skill-ups,
-- for the Options view's per-category toggles. Season of Discovery has its
-- own setting, so it isn't listed here.
function Materialist.GetUntrainedCategories(profKey)
	local prof = Materialist.Professions()[profKey]
	local counts = {}
	if prof and prof.recipes then
		local rank = CurrentRanks()[profKey] or prof.skill
		local s = Settings()
		for _, rec in pairs(prof.recipes) do
			if not rec.l and not IsSoD(rec.c) and SkillUp(rec, rank) ~= false and not BeyondHorizon(rec, rank, s) then
				local c = rec.c or "Other"
				counts[c] = (counts[c] or 0) + 1
			end
		end
	end
	local list = {}
	for name, count in pairs(counts) do
		list[#list + 1] = { name = name, count = count, key = profKey .. "|" .. name }
	end
	table.sort(list, function(a, b)
		return a.name < b.name
	end)
	return list
end
