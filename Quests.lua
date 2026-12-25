-- Materialist quest lookup: which quests an item is for, and where you are with
-- each of them. It works on its own, from three places:
--
--   * your quest log, as it is right now
--   * the list in QuestData.lua (see tools/quests.py), which covers items and
--     quests you haven't come across yet
--   * what it has seen for itself: quests that ask for an item the list doesn't
--     have are remembered for all your characters
--
-- It also decides which finished quests' items get a Delete button.
Materialist = Materialist or {}

local MAX_LINES = 3

-- Things that lots of quests ask for (cloth, ore, potions). For these, only
-- the quests in your log are worth a line. Weapons, armour, books and the rest
-- say more, since being for a quest is unusual for them.
local COMMON = { [0] = true, [5] = true, [6] = true, [7] = true } -- consumable, reagent, projectile, trade goods

local function Call(fn, ...)
	if type(fn) ~= "function" then
		return nil
	end
	local ok, a, b, c, d, e, f = pcall(fn, ...)
	if ok then
		return a, b, c, d, e, f
	end
end

local Log = C_QuestLog or {}

----------------------------------------------------------------------------
-- The list that ships with the addon. It's kept as two long strings and only
-- the lines asked for are read, which costs far less memory than a table with
-- an entry for each quest and item.
----------------------------------------------------------------------------
local function Row(rows, id, separator)
	local from = rows and rows:find("\n" .. id .. separator, 1, true)
	if from then
		from = from + #tostring(id) + 2
		return rows:sub(from, (rows:find("\n", from, true) or 0) - 1)
	end
end

local shippedLinks, shippedQuests = {}, {}
local isKey, hasUse = {}, {} -- item ID -> true, filled in as rows are read

-- { [quest ID] = how many it needs (0 if that isn't known), "s" if the item
-- starts it, "g" if you get it from the quest, or "p" if it's part of it some
-- other way }
local function ShippedLinks(itemID)
	local links = shippedLinks[itemID]
	if links == nil then
		links = {}
		local row = Materialist.QuestData and Row(Materialist.QuestData.itemRows, itemID, ":")
		for id, how in (row or ""):gmatch("(%d+)([^,]*)") do
			links[tonumber(id)] = (how == "s" or how == "p" or how == "g") and how or tonumber(how:match("%d+")) or 0
		end
		isKey[itemID] = row and row:find("k", 1, true) and true
		hasUse[itemID] = row and row:find("u", 1, true) and true
		shippedLinks[itemID] = links
	end
	return links
end

local function ShippedQuest(questID)
	local quest = shippedQuests[questID]
	if quest == nil then
		quest = false
		local row = Materialist.QuestData and Row(Materialist.QuestData.questRows, questID, "|")
		if row then
			local f = {}
			for part in (row .. "|"):gmatch("([^|]*)|") do
				f[#f + 1] = part ~= "" and part or false
			end
			quest = {
				title = f[1] or nil,
				side = f[2] or nil,
				classes = f[3] or nil,
				again = f[4] == "r",
				yearly = f[4] == "y",
				level = tonumber(f[5] or nil),
				map = tonumber(f[6] or nil),
				giver = f[7] or nil,
			}
		end
		shippedQuests[questID] = quest
	end
	return quest or nil
end

-- A quest the game says you can do again, when the list doesn't: having done
-- it once doesn't mean you're finished with what it takes.
local function RememberAgain(questID)
	local quest = ShippedQuest(questID)
	if MaterialistDB and not (quest and quest.again) and Call(Log.IsRepeatableQuest, questID) then
		MaterialistDB.questAgain = MaterialistDB.questAgain or {}
		MaterialistDB.questAgain[questID] = true
	end
end

----------------------------------------------------------------------------
-- Your quest log. Status.lua reads it on every change and hands it over.
----------------------------------------------------------------------------
local inLog = {} -- quest ID -> { title, objectives }
local asked = {} -- item name, lower case -> { [quest ID] = objective }
local special = {} -- item ID -> { [quest ID] = true }: a quest's own usable item
local wants = {} -- item ID -> what QuestWants found (false: nothing), until the log changes

-- "3/10 Frostmaul Shards" or "Frostmaul Shards: 3/10" -> "frostmaul shards"
local function ObjectiveName(text)
	return (text:gsub("^%s*%d+%s*/%s*%d+%s*", ""):gsub("%s*:%s*%d+%s*/%s*%d+.*$", ""):lower())
end

function Materialist.SetQuestLog(quests)
	inLog, asked, special, wants = {}, {}, {}, {}
	for _, quest in ipairs(quests) do
		inLog[quest.id] = quest
		RememberAgain(quest.id)
		for _, objective in ipairs(quest.objectives or {}) do
			if type(objective.text) == "string" and (objective.type == nil or objective.type == "item") then
				local name = ObjectiveName(objective.text)
				if name ~= "" then
					asked[name] = asked[name] or {}
					asked[name][quest.id] = objective
				end
			end
		end
		local link = Call(GetQuestLogSpecialItemInfo, quest.index)
		local itemID = type(link) == "string" and tonumber(link:match("item:(%d+)"))
		if itemID then
			special[itemID] = special[itemID] or {}
			special[itemID][quest.id] = true
		end
	end
end

local function ItemName(itemID)
	local name = C_Item and Call(C_Item.GetItemNameByID, itemID)
	return type(name) == "string" and name ~= "" and name:lower() or nil
end

----------------------------------------------------------------------------
-- What it has seen for itself, for items the list doesn't have, or doesn't
-- know how many a quest takes of.
----------------------------------------------------------------------------
local function Listed(itemID, questID, how)
	local listed = ShippedLinks(itemID)[questID]
	return listed ~= nil and not (listed == 0 and type(how) == "number" and how > 0)
end

local function ListedTitle(questID)
	local quest = ShippedQuest(questID)
	return quest and quest.title
end

local function Remember(itemID, questID, how, title)
	if not (MaterialistDB and itemID and questID and questID > 0) or Listed(itemID, questID, how) then
		return
	end
	MaterialistDB.questItems = MaterialistDB.questItems or {}
	MaterialistDB.questNames = MaterialistDB.questNames or {}
	local links = MaterialistDB.questItems[itemID] or {}
	MaterialistDB.questItems[itemID] = links
	if links[questID] == nil or links[questID] == 0 then
		links[questID] = how
	end
	if type(title) == "string" and title ~= "" and not ListedTitle(questID) then
		MaterialistDB.questNames[questID] = title
	end
end

-- At login: what the list has caught up with is dropped.
function Materialist.PruneLearned()
	local items = MaterialistDB.questItems
	if not items then
		return
	end
	local wanted = {}
	for itemID, links in pairs(items) do
		for questID, how in pairs(links) do
			if Listed(itemID, questID, how) then
				links[questID] = nil
			else
				wanted[questID] = true
			end
		end
		if not next(links) then
			items[itemID] = nil
		end
	end
	for questID in pairs(MaterialistDB.questNames or {}) do
		if not wanted[questID] or ListedTitle(questID) then
			MaterialistDB.questNames[questID] = nil
		end
	end
	for questID in pairs(MaterialistDB.questAgain or {}) do
		local quest = ShippedQuest(questID)
		if quest and quest.again then
			MaterialistDB.questAgain[questID] = nil
		end
	end
end

-- An item in your bags: starts is the quest the game says it starts, if any.
function Materialist.LearnQuestItem(itemID, starts)
	if starts then
		Remember(itemID, starts, "s")
	end
	local name = ItemName(itemID)
	for questID, objective in pairs(name and asked[name] or {}) do
		Remember(itemID, questID, tonumber(objective.numRequired) or 0, inLog[questID] and inLog[questID].title)
	end
end

-- The window where an NPC asks for a quest's items. This is the only place
-- some quests (repeatable ones that never reach your log) can be learned from.
function Materialist.LearnFromHandIn()
	local questID = Call(GetQuestID)
	if type(questID) ~= "number" or questID <= 0 then
		return
	end
	for i = 1, Call(GetNumQuestItems) or 0 do
		local _, _, count = Call(GetQuestItemInfo, "required", i)
		local link = Call(GetQuestItemLink, "required", i)
		local itemID = type(link) == "string" and tonumber(link:match("item:(%d+)"))
		if itemID then
			Remember(itemID, questID, tonumber(count) or 0, Call(GetTitleText))
			RememberAgain(questID)
		end
	end
end

----------------------------------------------------------------------------
-- Putting it together.
----------------------------------------------------------------------------
local requested = {}

-- The game's own name comes first (it's in your language), but it only knows
-- the ones it has met this session.
local function Title(questID, shipped)
	local title = inLog[questID] and inLog[questID].title or Call(Log.GetTitleForQuestID, questID)
	if type(title) == "string" and title ~= "" then
		return title
	end
	title = shipped and shipped.title or (MaterialistDB and MaterialistDB.questNames and MaterialistDB.questNames[questID])
	if not title and not requested[questID] then
		requested[questID] = true
		Call(Log.RequestLoadQuestByID, questID)
	end
	return title
end

local function ForYou(quest)
	if not quest then
		return true
	end
	local side = Call(UnitFactionGroup, "player")
	if quest.side and side and quest.side ~= side:sub(1, 1) then
		return false, quest.side == "A" and "Alliance only" or "Horde only"
	end
	if quest.classes then
		local _, class = Call(UnitClass, "player")
		local names = {}
		for token in quest.classes:gmatch("[^+]+") do
			if token == class then
				return true
			end
			names[#names + 1] = LOCALIZED_CLASS_NAMES_MALE and LOCALIZED_CLASS_NAMES_MALE[token] or (token:sub(1, 1) .. token:sub(2):lower())
		end
		if class then
			return false, table.concat(names, " or ") .. " only"
		end
	end
	return true
end

local ORDER = { ready = 1, log = 2, again = 3, open = 4, done = 5, other = 6 }

-- Every quest known to be for an item, the most pressing first. Each has:
--   id, title, item (how the item belongs to it, as in ShippedLinks)
--   state: "ready" (in your log, everything's done), "log", "again" (a
--     repeatable one you don't have now), "open" (never done), "done", or
--     "other" (for the other side or another class; why says which)
--   need, have: how many it takes and how many you have, when that's known
function Materialist.QuestsFor(itemID)
	local links = {}
	for questID, how in pairs(ShippedLinks(itemID)) do
		links[questID] = how
	end
	local seen = MaterialistDB and MaterialistDB.questItems and MaterialistDB.questItems[itemID]
	for questID, how in pairs(seen or {}) do
		if links[questID] == nil or links[questID] == 0 then
			links[questID] = how
		end
	end
	for questID in pairs(special[itemID] or {}) do
		links[questID] = links[questID] or "p"
	end
	local name = ItemName(itemID)
	local objectives = name and asked[name] or {}
	for questID, objective in pairs(objectives) do
		if type(links[questID]) ~= "number" or links[questID] == 0 then
			links[questID] = tonumber(objective.numRequired) or 0
		end
	end

	local list, yours = {}, false
	for questID, how in pairs(links) do
		local shipped = ShippedQuest(questID)
		local quest = { id = questID, item = how, title = Title(questID, shipped) }
		local forYou, why = ForYou(shipped)
		if inLog[questID] or Call(Log.IsOnQuest, questID) then
			quest.state = Call(Log.IsComplete, questID) and "ready" or "log"
		elseif not forYou then
			quest.state, quest.why = "other", why
		elseif (shipped and shipped.again) or (MaterialistDB and MaterialistDB.questAgain and MaterialistDB.questAgain[questID]) then
			quest.state = "again"
		elseif Call(Log.IsQuestFlaggedCompleted, questID) then
			quest.state = "done"
		else
			quest.state = "open"
		end
		if shipped then
			quest.giver, quest.map, quest.level, quest.yearly = shipped.giver, shipped.map, shipped.level, shipped.yearly
		end
		local objective = objectives[questID]
		if type(how) == "number" and how > 0 then
			quest.need = how
			quest.have = objective and tonumber(objective.numFulfilled) or Call(C_Item and C_Item.GetItemCount or GetItemCount, itemID)
		end
		yours = yours or quest.state ~= "other"
		list[#list + 1] = quest
	end
	table.sort(list, function(a, b)
		if ORDER[a.state] ~= ORDER[b.state] then
			return ORDER[a.state] < ORDER[b.state]
		end
		return a.id < b.id
	end)

	-- Several NPCs can give the same quest under different IDs: one line does.
	-- One you have, or can do again, also stands for its namesakes that you
	-- haven't started.
	local kept, names = {}, {}
	for _, quest in ipairs(list) do
		local title = quest.title
		local had = title and names[title]
		local same = had and (had == quest.state or (quest.state == "open" and had ~= "done"))
		if not same and (quest.state ~= "other" or not yours) then
			kept[#kept + 1] = quest
			if title and not had then
				names[title] = quest.state
			end
		end
	end
	return kept
end

-- What that adds up to, for the marks on your bags:
--   "now"  -- a quest in your log wants it, or a repeatable one takes it
--   "done" -- you've finished every quest it's known to be for
--   "later" -- it's for a quest you haven't started
--   nil    -- none known, or only for the other side or another class. Also when
--             a finished quest gave you it: it may be a tool you still use
function Materialist.QuestUse(itemID)
	local use
	for _, quest in ipairs(Materialist.QuestsFor(itemID)) do
		if quest.state == "ready" or quest.state == "log" or quest.state == "again" then
			return "now"
		elseif quest.state == "open" then
			use = "later"
		elseif quest.state == "done" and quest.item ~= "g" then
			use = use or "done"
		end
	end
	return use
end

-- What quests in your log ask for, or nil: { quests = { { id, title, need },
-- ... } }, need being how many, when that's known. Hundreds of quests take
-- ordinary things the game doesn't call quest items, such as cloth, leather
-- or meat, and Status.lua marks those Needed for as long as you have the
-- quest. Only what a quest asks for counts: an item that starts one, or that
-- you have to open for one, doesn't.
function Materialist.QuestWants(itemID)
	local entry = wants[itemID]
	if entry ~= nil then
		return entry or nil
	end
	local needs = {}
	local learned = MaterialistDB and MaterialistDB.questItems and MaterialistDB.questItems[itemID]
	for _, links in ipairs({ ShippedLinks(itemID), learned or {} }) do
		for questID, how in pairs(links) do
			if inLog[questID] and type(how) == "number" and how > 0 then
				needs[questID] = needs[questID] or how
			end
		end
	end
	local name = ItemName(itemID)
	for questID, objective in pairs(name and asked[name] or {}) do
		needs[questID] = tonumber(objective.numRequired) or needs[questID] or 0
	end
	local quests = {}
	for questID, need in pairs(needs) do
		quests[#quests + 1] = { id = questID, title = Title(questID, ShippedQuest(questID)), need = need > 0 and need or nil }
	end
	table.sort(quests, function(a, b)
		return a.id < b.id
	end)
	entry = #quests > 0 and { quests = quests } or false
	if name then -- without it, your log can't be searched for the item yet
		wants[itemID] = entry
	end
	return entry or nil
end

----------------------------------------------------------------------------
-- Deleting what a finished quest left behind: the Delete button on "Done"
-- rows in the list.
----------------------------------------------------------------------------
local WEAPON, ARMOR, KEY = 2, 4, 13

-- Why an item may still be wanted though its quests are finished, or nil. Such
-- an item never gets a Delete button. opens: right-clicking it opens it.
function Materialist.KeepReason(itemID, opens)
	local links = ShippedLinks(itemID) -- also fills in isKey and hasUse
	local classID = C_Item and select(6, Call(C_Item.GetItemInfoInstant, itemID))
	if not classID then
		return "the game hasn't said what it is yet"
	elseif isKey[itemID] or classID == KEY then
		return "it's a key"
	elseif opens or hasUse[itemID] or Call(C_Item.GetItemSpell, itemID) then
		return "it has a use"
	elseif classID == WEAPON or classID == ARMOR then
		return "you can equip it"
	end
	for questID, how in pairs(links) do
		local quest = ShippedQuest(questID)
		if how == "g" then
			return "a quest gave it to you"
		elseif quest and quest.yearly then
			return "its quest comes back every year"
		end
	end
end

local function InBags(itemID)
	local first, stacks, count = nil, 0, 0
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID == itemID then
				local n = info.stackCount or 1
				stacks, count = stacks + 1, count + n
				if not first and not info.isLocked then
					first = { bag = bag, slot = slot, count = n, link = info.hyperlink, opens = info.hasLoot }
				end
			end
		end
	end
	return first, stacks, count
end

-- The stack a click on Delete would delete, and how many stacks there are; or
-- nil if this item isn't one to delete.
function Materialist.StackToDelete(itemID)
	if Materialist.GetItemStatus(itemID) ~= "questdone" then
		return nil
	end
	local stack, stacks, count = InBags(itemID)
	if stack and not Materialist.KeepReason(itemID, stack.opens) then
		return stack, stacks, count
	end
end

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

-- Has to run straight from a click on a button of our own: the game turns it
-- down otherwise, and allows one stack for each click.
function Materialist.DeleteStack(itemID)
	local stack, _, before = Materialist.StackToDelete(itemID)
	if not stack then
		return
	end
	if InCombatLockdown() then
		Say("wait until you're out of combat to delete things.")
		return
	end
	if CursorHasItem() or GetCursorInfo() or (SpellIsTargeting and SpellIsTargeting()) then
		Say("put down what you're holding first, then click Delete again.")
		return
	end
	C_Container.PickupContainerItem(stack.bag, stack.slot)
	local kind, held = GetCursorInfo()
	if kind == "item" and held == itemID then
		DeleteCursorItem()
	end
	if CursorHasItem() then
		ClearCursor() -- the game said no: put it back
	end
	-- Said only once your bags show it's gone.
	C_Timer.After(1, function()
		local _, _, after = InBags(itemID)
		local item = stack.link or "it"
		if after < before then
			Say(("deleted %s%s."):format(item, stack.count > 1 and (" x" .. stack.count) or ""))
		else
			Say(("the game didn't delete %s. To do it yourself, drag it out of your bags."):format(item))
		end
	end)
end

----------------------------------------------------------------------------
-- Tooltip lines.
----------------------------------------------------------------------------
local COLOR = {
	ready = { 0.4, 1, 0.4 },
	log = { 1, 0.82, 0.2 },
	again = { 0.55, 0.75, 1 },
	open = { 1, 0.8, 0.4 },
	done = { 0.6, 0.6, 0.6 },
	other = { 0.6, 0.6, 0.6 },
}

local function Where(quest)
	if not quest.giver then
		return ""
	end
	local info = quest.map and C_Map and Call(C_Map.GetMapInfo, quest.map)
	local zone = type(info) == "table" and info.name
	return (". Quest giver: %s%s"):format(quest.giver, zone and (" in " .. zone) or "")
end

local function Describe(quest)
	local count = quest.need and quest.have and (quest.have >= quest.need and ("the %d it needs"):format(quest.need) or ("%d of %d"):format(quest.have, quest.need))
	local text
	if quest.state == "ready" then
		text = "in your log, ready to hand in"
	elseif quest.state == "log" then
		text = "in your log" .. (count and (", you have " .. count) or "")
	elseif quest.state == "again" then
		text = "repeatable" .. (quest.item == "s" and ", and this item starts it" or (count and (", you have " .. count) or "") .. Where(quest))
	elseif quest.state == "done" then
		text = quest.item == "g" and "finished (this came from it)" or "finished"
	elseif quest.state == "other" then
		text = quest.why
	else
		text = quest.item == "s" and "not started, and this item starts it" or ("not started" .. (count and (", you have " .. count) or "") .. Where(quest))
		local level = Call(UnitLevel, "player")
		if quest.level and level and level < quest.level then
			text = text .. (" (from level %d)"):format(quest.level)
		end
		if quest.yearly then
			text = text .. " (holiday quest)"
		end
	end
	return ("Quest: %s (%d): %s"):format(quest.title or "name not known", quest.id, text)
end

-- flagged: the game itself says it's a quest item.
function Materialist.AddQuestLines(tooltip, itemID, flagged)
	local classID = C_Item and select(6, Call(C_Item.GetItemInfoInstant, itemID))
	local common = COMMON[classID or -1] and not flagged
	local shown, more = 0, 0
	for _, quest in ipairs(Materialist.QuestsFor(itemID)) do
		if not common or quest.state == "ready" or quest.state == "log" or quest.item == "s" then
			if shown < MAX_LINES then
				shown = shown + 1
				local c = COLOR[quest.state]
				tooltip:AddLine(Describe(quest), c[1], c[2], c[3], true)
			else
				more = more + 1
			end
		end
	end
	if more > 0 then
		tooltip:AddLine(("and %d more %s"):format(more, more == 1 and "quest" or "quests"), 0.6, 0.6, 0.6)
	end
	return shown
end

-- For /mats status.
function Materialist.QuestListInfo()
	local data = Materialist.QuestData
	local learned = 0
	for _ in pairs(MaterialistDB and MaterialistDB.questItems or {}) do
		learned = learned + 1
	end
	return ("quest list: %s, plus %d %s it has seen for itself"):format(
		data and ("%d items and %d quests, from %s"):format(data.items, data.quests, data.pulled) or "not loaded",
		learned,
		learned == 1 and "item" or "items"
	)
end
