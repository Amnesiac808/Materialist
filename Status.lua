-- Turns the saved recipe data into a verdict per item, applying the current
-- settings, untrained-category exclusions and your own overrides at lookup
-- time. Verdicts:
--   "needed" -- a recipe you know still gives skill-ups from it, a quest in
--               your log wants it, or it's a tool one of your professions
--               needs in your bags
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

local BLACKSMITHING, LEATHERWORKING, ALCHEMY, COOKING, MINING = 164, 165, 171, 185, 186
local ENGINEERING, ENCHANTING, FISHING, SKINNING = 202, 333, 356, 393

-- Tools a profession needs in your bags but never uses up, so they never show
-- up as ingredients: item ID -> the professions that need them. The list is
-- the game's own (its SpellTotems and TotemCategory tables).
local TOOLS = {
	[6218] = { ENCHANTING }, -- Runed Copper Rod
	[6339] = { ENCHANTING }, -- Runed Silver Rod
	[11130] = { ENCHANTING }, -- Runed Golden Rod
	[11145] = { ENCHANTING }, -- Runed Truesilver Rod
	[16207] = { ENCHANTING }, -- Runed Arcanite Rod
	[6219] = { ENGINEERING }, -- Arclight Spanner
	[10498] = { ENGINEERING }, -- Gyromatic Micro-Adjustor
	[9149] = { ALCHEMY }, -- Philosopher's Stone
	[13503] = { ALCHEMY }, -- Alchemist's Stone, which works as one
	[15846] = { LEATHERWORKING }, -- Salt Shaker
	[5956] = { BLACKSMITHING, ENGINEERING }, -- Blacksmith Hammer
	[285280] = { BLACKSMITHING, ENGINEERING }, -- Mithril Blacksmith Hammer
	[285281] = { BLACKSMITHING, ENGINEERING }, -- Arcanite Blacksmith Hammer
	[2901] = { MINING }, -- Mining Pick
	[6206] = { MINING }, -- Rock Chipper
	[259229] = { MINING }, -- Vindael's Spectral Pickaxe
	[7005] = { SKINNING }, -- Skinning Knife
	[269716] = { SKINNING }, -- Keen Skinning Knife
	[4471] = { COOKING }, -- Flint and Tinder
}
-- The ones another player makes and can mail to you. The rest bind to you, or
-- come from a vendor.
local MAILED_TOOLS = { 6219, 10498, 15846 }
local WEAPON, FISHING_POLE = 2, 20 -- any weapon of this kind is Fishing's tool
local FISHING_TOOL = { FISHING }

-- Things you turn into another material by using them, which no recipe says.
-- Enchanting's essences go both ways: three lesser make a greater, and a
-- greater makes three lesser. So if you need one, you need the other.
local ESSENCES = {
	[10938] = 10939, -- Magic
	[10998] = 11082, -- Astral
	[11134] = 11135, -- Mystic
	[11174] = 11175, -- Nether
	[16202] = 16203, -- Eternal
}
local DEEPROCK_SALT, REFINED_SALT = 8150, 15409 -- made with a Salt Shaker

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
	-- Needed for a quest: the book on the game's own quest windows.
	quest = { path = "Interface\\QuestFrame\\UI-QuestLog-BookIcon", crop = true },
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
	if entry and entry.quests then
		return Materialist.STATUS_ICON.quest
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
-- The account-wide bank and the keyring are left out, and so are the ones
-- that hold the bank's own tabs or bags rather than what you put in them.
local bagIndexes, bankIndexes
local HOLDS_BAGS = { characterbanktab = true, bankbag = true }

function Materialist.Containers()
	if not bagIndexes then
		bagIndexes, bankIndexes = {}, {}
		local seen = {}
		for name, index in pairs(Enum.BagIndex or {}) do
			local lower = name:lower()
			if not seen[index] and not HOLDS_BAGS[lower] and not lower:find("^account") and not lower:find("^keyring") then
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
local questSeen -- the same without its numbers, to tell a new quest from progress on one
local questVerdicts = {}
local QUEST_ENTRY = {}

-- Returns whether anything changed that a mark could depend on. Picking up
-- the next Wolf Fang (3/8 to 4/8) doesn't count.
function Materialist.ReadQuestLog()
	if not (C_QuestLog and C_QuestLog.GetNumQuestLogEntries and C_QuestLog.GetInfo) then
		return
	end
	local ok, n = pcall(C_QuestLog.GetNumQuestLogEntries)
	if not ok or type(n) ~= "number" then
		return
	end
	local parts, quests, ids = {}, {}, {}
	for i = 1, n do
		local okInfo, info = pcall(C_QuestLog.GetInfo, i)
		if okInfo and type(info) == "table" and not info.isHeader and info.questID then
			local quest = { id = info.questID, title = info.title, index = i }
			quests[#quests + 1] = quest
			ids[#ids + 1] = info.questID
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
	local before = questSeen
	questSeen = questText:gsub("%d+", "") .. table.concat(ids, ",")
	return questSeen ~= before
end

-- Whether the game itself calls something in your bags a quest item.
function Materialist.IsQuestItem(itemID)
	return questItems[itemID] ~= nil
end

function Materialist.ReadQuestItems()
	questItems = {}
	questVerdicts = {}
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local starts = Materialist.SlotQuest(bag, slot)
			local info = starts ~= nil and C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID then
				questItems[info.itemID] = starts
				if Materialist.LearnQuestItem then
					Materialist.LearnQuestItem(info.itemID, starts)
				end
			end
		end
	end
	-- What's in your bank, as it was at your last visit (Panel.lua notes it).
	local bank = MaterialistCharDB and MaterialistCharDB.bank
	for itemID, rec in pairs(bank and bank.items or {}) do
		if rec.quest ~= nil and questItems[itemID] == nil then
			questItems[itemID] = rec.quest
		end
	end
end

-- What the game says about a slot's quest: the ID of the quest its item
-- starts, false for any other quest item, nil for anything else.
function Materialist.SlotQuest(bag, slot)
	if not C_Container.GetContainerItemQuestInfo then
		return nil
	end
	local ok, quest = pcall(C_Container.GetContainerItemQuestInfo, bag, slot)
	if ok and quest and (quest.isQuestItem or quest.questID) then
		return quest.questID or false
	end
	return nil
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

-- Every profession the game says you have, gathering ones too; nil when it
-- can't say.
local function MyProfessions()
	if not (GetProfessions and GetProfessionInfo) then
		return nil
	end
	local list, profs = {}, { GetProfessions() }
	for i = 1, 8 do
		if profs[i] then
			local ok, name, icon, rank, maxRank, _, _, skillLine = pcall(GetProfessionInfo, profs[i])
			if ok and skillLine then
				list[#list + 1] = {
					key = tostring(skillLine),
					skillLine = skillLine,
					name = name,
					icon = icon,
					rank = rank,
					maxRank = maxRank,
				}
			end
		end
	end
	return list
end

-- Your crafting professions (gathering ones have nothing to scan), with
-- whether each has been scanned. Also lists anything scanned that
-- GetProfessions didn't report, so no saved profession goes missing.
function Materialist.GetCraftingProfessions()
	local list, seen = {}, {}
	local saved = Materialist.Professions()
	local cap = tonumber(Settings().maxSkill) or 300
	local mine = MyProfessions()
	for _, p in ipairs(mine or {}) do
		if not GATHERING[p.skillLine] then
			local data = saved[p.key]
			seen[p.key] = true
			p.maxed = p.rank ~= nil and p.rank >= cap
			p.scanned = data ~= nil and data.recipes ~= nil
			list[#list + 1] = p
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
	return list, mine ~= nil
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

-- The entry for a tool one of your professions needs, or nil. A tool counts
-- for as long as you have the profession, maxed or not: without it in your
-- bags the recipes can't be made at all.
local function ToolEntry(itemID)
	local lines = TOOLS[itemID]
	if not lines then
		local classID, subClassID = ItemClass(itemID)
		if classID ~= WEAPON or subClassID ~= FISHING_POLE then
			return nil
		end
		lines = FISHING_TOOL
	end
	local entry = toolEntries[lines]
	if entry == nil then
		local names, key = {}, nil
		for _, line in ipairs(lines) do
			local k = tostring(line)
			if profNames[k] then
				names[#names + 1] = profNames[k]
				key = key or k
			end
		end
		entry = key and { tool = table.concat(names, " and "), k = key } or false
		toolEntries[lines] = entry
	end
	return entry or nil
end

-- What the item's binding rules out: bound is true for one that binds when
-- you pick it up, so it can't be mailed or auctioned; stuck, for one no vendor
-- buys either.
local ON_PICKUP = 1
local binding = {}
local FREE = {}
local function Binding(itemID)
	local b = binding[itemID]
	if not b then
		local getInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
		if not getInfo then
			return FREE
		end
		local ok, name, _, _, _, _, _, _, _, _, _, price, _, _, bind = pcall(getInfo, itemID)
		if not (ok and name) then
			return FREE -- the game hasn't loaded it yet
		end
		b = { bound = bind == ON_PICKUP }
		b.stuck = b.bound and (tonumber(price) or 0) == 0
		binding[itemID] = b
	end
	return b
end

local function ByName(a, b)
	return (a.n or "") < (b.n or "")
end

local GREY = 3 -- a recipe's colour at your skill, as the game numbers them: orange is 0

-- Whether a recipe can still give a skill-up at this rank. On WoW Forever the
-- game says every recipe can, even ones you've long outlevelled, so where it
-- reports the skill a recipe goes grey at, that decides instead -- and it keeps
-- learned recipes current as your skill rises, without waiting for a rescan.
local function SkillUp(rec, rank)
	if rec.t and rank then
		if rank >= rec.t then
			return false
		end
		if not rec.l then
			return true
		end
	elseif rec.d == GREY then
		return false -- grey already, with no level given: it never gives any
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
	return ((realm or ""):gsub("[%s%-]", ""):lower())
end

-- Which of your characters share a mailbox and an auction house: the realm,
-- or on WoW Forever, which has no realms and gives an empty name, the number
-- of the rules the character plays under (its auction houses go by that too).
-- "" when neither is known yet.
function Materialist.World()
	local realm = GetNormalizedRealmName and GetNormalizedRealmName() or (GetRealmName and GetRealmName())
	if type(realm) == "string" and realm ~= "" then
		return realm
	end
	local rules = _G.C_GameRules
	if rules and rules.GetCurrentGameModeRecordID then
		local ok, id = pcall(rules.GetCurrentGameModeRecordID)
		if ok and type(id) == "number" and id > 0 then
			return tostring(id)
		end
	end
	return ""
end

local function MyRealm()
	return NormRealm(Materialist.World())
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
	-- Tools this character still has to get.
	local count = C_Item and C_Item.GetItemCount or GetItemCount
	for _, itemID in ipairs(MAILED_TOOLS) do
		local tool = ToolEntry(itemID)
		if tool then
			any = true
			local ok, have = pcall(count, itemID, true) -- in the bank too
			if not (ok and tonumber(have) and have > 0) then
				items[itemID] = "n" .. tool.tool
			end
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
-- the same faction, on the same or a connected realm. Up to 1.15.0 characters
-- on WoW Forever were saved without a realm; those count until they log in
-- again.
local function Mailable()
	local myRealm, myFaction = MyRealm(), UnitFactionGroup("player")
	local connected = {}
	if GetAutoCompleteRealms then
		for _, realm in ipairs(GetAutoCompleteRealms() or {}) do
			connected[NormRealm(realm)] = true
		end
	end
	return function(c)
		local realm = c.realm or ""
		return c.faction == myFaction and (realm == "" or realm == myRealm or connected[realm] == true)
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
	local reachable = Mailable()
	local list = {}
	for guid, alt in pairs(MaterialistDB.alts) do
		if guid ~= me then
			list[#list + 1] = {
				guid = guid,
				reachable = reachable(alt),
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
-- at least one profession, and not just after login, so a list that hasn't
-- loaded or is still half loaded can't wipe your scans. On Forever the list
-- includes First Aid.
local SETTLED = 10 -- seconds after login
local function ForgetUnlearned()
	local mine = MyProfessions()
	if not mine or #mine == 0 or GetTime() - (Materialist.loginAt or -math.huge) < SETTLED then
		return
	end
	local current = {}
	for _, p in ipairs(mine) do
		current[p.key] = true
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
	for _, p in ipairs(MyProfessions() or {}) do
		profNames[p.key], profIcons[p.key] = p.name, p.icon
	end
	for _, p in ipairs(crafting) do
		ranks[p.key] = p.rank
		profNames[p.key] = profNames[p.key] or p.name
		profIcons[p.key] = profIcons[p.key] or p.icon
		if not p.scanned then
			allScanned = false
		end
	end

	index = {}
	local producers = {} -- item ID -> recipes you know (or would count) that make it
	local function Makes(itemID, maker)
		producers[itemID] = producers[itemID] or {}
		table.insert(producers[itemID], maker)
	end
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
					Makes(rec.o, { r = rec.r, l = rec.l, n = rec.n, p = prof.name, k = profKey })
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
	for lesser, greater in pairs(ESSENCES) do
		Makes(greater, { r = { lesser }, l = true, turns = greater })
		Makes(lesser, { r = { greater }, l = true, turns = lesser })
	end
	Makes(REFINED_SALT, { r = { DEEPROCK_SALT }, l = true, turns = REFINED_SALT })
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
					local key = (want == "need" and m.l) and "need" or "keep"
					local tag = output .. key
					for _, itemID in ipairs(m.r) do
						local ie = index[itemID]
						if not ie then
							ie = {}
							index[itemID] = ie
						end
						ie.via = ie.via or {}
						-- Something you turn into another thing adds a reason only
						-- if there's none yet: essences turn into each other, so
						-- the two would go on giving each other reasons.
						local enough = m.turns and (ie.need or ie[key])
						if not (ie.via[tag] or enough) then
							ie.via[tag] = true
							ie.used = true
							ie[key] = ie[key] or {}
							table.insert(ie[key], {
								p = m.p or why.p,
								n = m.n,
								k = m.k or why.k,
								turns = m.turns,
								via = why.via or why.n,
							})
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
	local tool = ToolEntry(itemID)
	if tool then
		return "needed", tool
	end
	local s = Settings()
	local material = not s.ignoreNonMaterials or IsMaterial(itemID)
	local e = material and index[itemID] or nil
	if e and e.need then
		return "needed", e
	end
	-- Quests ask for all sorts, weapons and potions too, so this comes before
	-- anything about materials. What the game itself calls a quest item needs
	-- no mark while its quest is in your log.
	local wanted = questItems[itemID] == nil and Materialist.QuestWants and Materialist.QuestWants(itemID)
	if wanted then
		return "needed", wanted
	end
	if not material then
		return nil
	end
	if e and e.keep then
		return "keep", e
	end
	local status
	if e then
		status = not e.unclear and e.used and "safe" or nil
	elseif s.flagUnused and allScanned and ItemClass(itemID) == TRADE_GOODS then
		status = "unused"
	end
	local binds = Binding(itemID)
	if not binds.bound then
		return WithAlts(itemID, status, e)
	elseif binds.stuck then
		return nil -- there's no way to sell it, so nothing to say
	end
	return status, e
end

-- For a mark, a tooltip or a Sell button: whether the item is one to hold on
-- to, so it's never sold.
local HOLD = { needed = true, keep = true, alt = true }
function Materialist.IsKept(itemID)
	return HOLD[(Materialist.GetItemStatus(itemID))] == true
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

----------------------------------------------------------------------------
-- Skill-ups: the recipes you know that still give them, and how many of each
-- you could make from your bags and bank. What you'd make on the way counts
-- as well: bolts from cloth, or a greater essence from three lesser ones.
----------------------------------------------------------------------------
-- You can make one of these, then it's ten minutes to four days before the
-- next. From the game's own SpellCooldowns table: asked directly, it can leave
-- out the ones that share a cooldown, as the transmutes do.
local COOLDOWN = {}
for _, recipeID in ipairs({
	11479, -- Transmute: Iron to Gold
	11480, -- Transmute: Mithril to Truesilver
	17187, -- Transmute: Arcanite
	17559, 17560, 17561, 17562, 17563, 17564, 17565, 17566, -- the elemental transmutes
	25146, -- Transmute: Elemental Fire
	1317279, -- Transmute: Legionite
	18560, -- Mooncloth
	22430, -- Refined Scale of Onyxia
}) do
	COOLDOWN[recipeID] = true
end

local function HasCooldown(recipeID)
	local wait = GetSpellBaseCooldown and tonumber((GetSpellBaseCooldown(recipeID))) or 0
	return COOLDOWN[recipeID] or wait > 0
end

-- What you have of everything, and how much of that is in the bank.
local function Stock()
	local counts, inBank = CountBags() or {}, {}
	local bank = Settings().includeBank and MaterialistCharDB.bank
	for itemID, rec in pairs(bank and bank.items or {}) do
		inBank[itemID] = rec.c
		counts[itemID] = (counts[itemID] or 0) + rec.c
	end
	return counts, inBank
end

-- Item ID -> the ways you have of making it: { r =, q =, makes = }.
local function PartMakers()
	local makers = {}
	local function Add(itemID, recipeID, reagents, counts, makes)
		makers[itemID] = makers[itemID] or {}
		table.insert(makers[itemID], { id = recipeID, r = reagents, q = counts, makes = makes })
	end
	for _, prof in pairs(Materialist.Professions()) do
		for recipeID, rec in pairs(prof.recipes or {}) do
			if rec.l and rec.o and rec.q and not HasCooldown(recipeID) then
				Add(rec.o, recipeID, rec.r, rec.q, rec.oq or 1)
			end
		end
	end
	for lesser, greater in pairs(ESSENCES) do
		Add(greater, 0, { lesser }, { [lesser] = 3 }, 1)
		Add(lesser, 0, { greater }, { [greater] = 1 }, 3)
	end
	for _, list in pairs(makers) do
		table.sort(list, function(a, b)
			return a.id < b.id
		end)
	end
	return makers
end

local function Copy(t)
	local copy = {}
	for k, v in pairs(t) do
		copy[k] = v
	end
	return copy
end

-- Takes n of an item from what you have, making whatever's short; plan.made
-- collects what that was. False, with the plan as it was, when it can't.
local function Take(plan, itemID, n, depth)
	local have = plan.stock[itemID] or 0
	local short = n - (have - (plan.used[itemID] or 0))
	if short <= 0 then
		plan.used[itemID] = (plan.used[itemID] or 0) + n
		return true
	end
	if depth == 0 then
		return false
	end
	for _, m in ipairs(plan.makers[itemID] or {}) do
		local crafts = math.ceil(short / m.makes)
		local used, made = Copy(plan.used), Copy(plan.made)
		plan.used[itemID] = have
		local ok = true
		for _, part in ipairs(m.r) do
			ok = ok and Take(plan, part, crafts * (m.q[part] or 1), depth - 1)
		end
		if ok then
			plan.made[itemID] = (plan.made[itemID] or 0) + crafts * m.makes
			plan.used[itemID] = plan.used[itemID] - (crafts * m.makes - short) -- what's left over
			return true
		end
		plan.used, plan.made = used, made
	end
	return false
end

local DEEPEST = 3 -- parts made from parts made from parts
local function NewPlan(stock, makers)
	return { stock = stock, makers = makers, used = {}, made = {} }
end

-- How many of a recipe you could make, up to most, and what you'd have to
-- make first for that many.
local function HowMany(rec, stock, makers, most)
	local function Try(n)
		local plan = NewPlan(stock, makers)
		for _, itemID in ipairs(rec.r) do
			if not Take(plan, itemID, n * (rec.q[itemID] or 1), DEEPEST) then
				return nil
			end
		end
		return plan.made
	end
	local yes, no, first = 0, 1, nil
	while no <= most do
		local made = Try(no)
		if not made then
			break
		end
		yes, no, first = no, no * 2, made
	end
	no = math.min(no, most + 1)
	while no - yes > 1 do
		local n = math.floor((yes + no) / 2)
		local made = Try(n)
		if made then
			yes, first = n, made
		else
			no = n
		end
	end
	return yes, first
end

-- The reagents you can't come up with for even one.
local function MissingFor(rec, stock, makers)
	local plan, missing = NewPlan(stock, makers), {}
	for _, itemID in ipairs(rec.r) do
		if not Take(plan, itemID, rec.q[itemID] or 1, DEEPEST) then
			missing[#missing + 1] = itemID
		end
	end
	return missing
end

-- Returns the list, the ones you can make first, then orange before yellow
-- before green, and what's behind a gap in it: full, professions that need
-- their next rank trained before anything counts, and old, whether there are
-- recipes last scanned by a version that didn't save how much they take.
function Materialist.GetSkillUps()
	local list, full, old = {}, {}, false
	local saved = Materialist.Professions()
	local stock, inBank = Stock()
	local makers = PartMakers()
	for _, p in ipairs((Materialist.GetCraftingProfessions())) do
		local recipes = p.scanned and not p.maxed and saved[p.key].recipes or {}
		if p.scanned and not p.maxed and p.rank and p.maxRank and p.rank >= p.maxRank then
			full[#full + 1] = p.name
			recipes = {}
		end
		for recipeID, rec in pairs(recipes) do
			if rec.l and SkillUp(rec, p.rank) then
				if rec.q then
					local waits = HasCooldown(recipeID)
					local can, first = HowMany(rec, stock, makers, waits and 1 or 999)
					list[#list + 1] = {
						n = rec.n or "?",
						p = p.name,
						icon = p.icon,
						rank = p.rank,
						d = rec.d,
						t = rec.t,
						o = rec.o,
						r = rec.r,
						q = rec.q,
						can = can,
						first = first,
						waits = waits,
						missing = can == 0 and MissingFor(rec, stock, makers) or nil,
						stock = stock,
						inBank = inBank,
					}
				else
					old = true
				end
			end
		end
	end
	table.sort(list, function(a, b)
		local da, db = a.d or GREY, b.d or GREY -- the game doesn't always give a colour
		if (a.can > 0) ~= (b.can > 0) then
			return a.can > 0
		elseif da ~= db then
			return da < db
		elseif a.can ~= b.can then
			return a.can > b.can
		elseif a.missing and #a.missing ~= #b.missing then
			return #a.missing < #b.missing
		end
		return a.n < b.n
	end)
	return list, full, old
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
