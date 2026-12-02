-- Reads the profession window that's currently open and saves every recipe in
-- it, learned or not: its reagents and how many of each, what it makes and how
-- many, whether it can still give a skill-up, its colour at your current
-- skill, the skill at which it goes grey, its sub-line and its category.
-- Verdicts are worked out from this at lookup time (Status.lua), so changing a
-- setting applies immediately instead of waiting for a rescan.

-- The window can list its recipes a moment before the game says which
-- profession they belong to (ID 0, no name). Nil until it does: saved under
-- 0, they showed as a nameless "?/?" profession whose recipes never updated.
local function GetProfessionIdentity()
	local base = C_TradeSkillUI.GetBaseProfessionInfo and C_TradeSkillUI.GetBaseProfessionInfo()
	local id = base and tonumber(base.professionID)
	local name = base and base.professionName
	if id and id > 0 and type(name) == "string" and name ~= "" then
		return tostring(id), name
	end
	return nil
end

-- Tries left to read a window whose profession isn't known yet. The update
-- events may all have fired by the time it is.
local RETRY_DELAY, MAX_RETRIES = 0.5, 6
local retriesLeft = MAX_RETRIES

-- Prefers the child (actual crafting) profession's rank over the base one's,
-- matching how AuctionMaster reads it on this client.
local function GetSkillRank()
	local child = C_TradeSkillUI.GetChildProfessionInfo and C_TradeSkillUI.GetChildProfessionInfo()
	if child and child.maxSkillLevel and child.maxSkillLevel > 0 then
		return child.skillLevel, child.maxSkillLevel
	end
	local base = C_TradeSkillUI.GetBaseProfessionInfo and C_TradeSkillUI.GetBaseProfessionInfo()
	if base and base.maxSkillLevel and base.maxSkillLevel > 0 then
		return base.skillLevel, base.maxSkillLevel
	end
	return nil, nil
end

-- true/false when the game says plainly, nil when it doesn't -- never guessed,
-- since a wrong guess is exactly how a "sell" verdict goes wrong.
local function CanRecipeSkillUp(info, difficultyEnum)
	if info.canSkillUp ~= nil then
		return info.canSkillUp
	end
	if difficultyEnum and info.relativeDifficulty ~= nil then
		return info.relativeDifficulty ~= difficultyEnum.Trivial
	end
	return nil
end

-- A linked recipe list, a guildmate's profession or an NPC crafter all open
-- this same window; reading one of those would overwrite your data with theirs.
local NOT_YOURS = { "IsTradeSkillLinked", "IsTradeSkillGuild", "IsTradeSkillGuildMember", "IsNPCCrafting", "IsRuneforging" }

local function ViewingSomeoneElse()
	for _, fn in ipairs(NOT_YOURS) do
		local check = C_TradeSkillUI[fn]
		if check then
			local ok, result = pcall(check)
			if ok and result then
				return true
			end
		end
	end
	return false
end

local function MakeCategoryNamer()
	local cache = {}
	local getInfo = C_TradeSkillUI.GetCategoryInfo
	local function Lookup(id)
		if not (getInfo and id and id ~= 0) then
			return nil
		end
		local ok, cat = pcall(getInfo, id)
		return ok and cat or nil
	end
	return function(categoryID)
		if not categoryID then
			return "Other"
		end
		local name = cache[categoryID]
		if name then
			return name
		end
		local cat = Lookup(categoryID)
		name = cat and cat.name and cat.name ~= "" and cat.name or "Other"
		local parent = cat and Lookup(cat.parentCategoryID)
		if parent and parent.name and parent.name ~= "" then
			name = parent.name .. " / " .. name
		end
		cache[categoryID] = name
		return name
	end
end

-- The profession sub-line a recipe belongs to. Season of Discovery recipes,
-- still present in this game's data, sit in their own sub-line.
local function SkillLineFor(recipeID)
	if not C_TradeSkillUI.GetTradeSkillLineForRecipe then
		return nil
	end
	local ok, lineID = pcall(C_TradeSkillUI.GetTradeSkillLineForRecipe, recipeID)
	return ok and lineID or nil
end

-- The recipe's basic reagents, how many of each it takes, the item it makes
-- (nil for enchants) and how many of it.
local function ReadSchematic(recipeID, reagentTypeEnum)
	local reagents, counts, seen = {}, {}, {}
	local ok, schematic = pcall(C_TradeSkillUI.GetRecipeSchematic, recipeID, false)
	if not (ok and schematic and schematic.reagentSlotSchematics) then
		return reagents
	end
	for _, slot in ipairs(schematic.reagentSlotSchematics) do
		local isBasic = (not reagentTypeEnum) or slot.reagentType == reagentTypeEnum.Basic
		if isBasic and slot.reagents then
			local need = tonumber(slot.quantityRequired)
			local inSlot = {}
			for _, reagent in ipairs(slot.reagents) do
				local id = reagent.itemID
				if id and not inSlot[id] then
					inSlot[id] = true
					if not seen[id] then
						seen[id] = true
						reagents[#reagents + 1] = id
					end
					-- Each choice in a slot needs the slot's full amount; an item
					-- that fills two slots needs both.
					if need and need > 0 then
						counts[id] = (counts[id] or 0) + need
					end
				end
			end
		end
	end
	local made = tonumber(schematic.quantityMin)
	return reagents, schematic.outputItemID, next(counts) and counts or nil, made and made > 0 and made or 1
end

function Materialist:ScanOpenProfession()
	if
		not (
			C_TradeSkillUI
			and C_TradeSkillUI.GetAllRecipeIDs
			and C_TradeSkillUI.GetRecipeInfo
			and C_TradeSkillUI.GetRecipeSchematic
		)
	then
		return
	end
	if ViewingSomeoneElse() then
		return
	end

	local ok, recipeIDs = pcall(C_TradeSkillUI.GetAllRecipeIDs)
	if not ok or not recipeIDs or #recipeIDs == 0 then
		return
	end
	local profKey, profName = GetProfessionIdentity()
	if not profKey then
		if retriesLeft > 0 then
			retriesLeft = retriesLeft - 1
			C_Timer.After(RETRY_DELAY, function()
				Materialist:ScanOpenProfession()
			end)
		end
		return
	end
	retriesLeft = MAX_RETRIES
	Materialist.EnsureDB()

	local difficultyEnum = Enum.TradeskillRelativeDifficulty
	local reagentTypeEnum = Enum.CraftingReagentType
	local CategoryName = MakeCategoryNamer()
	local recipes, anyLearned = {}, false

	for _, recipeID in ipairs(recipeIDs) do
		local okInfo, info = pcall(C_TradeSkillUI.GetRecipeInfo, recipeID)
		if okInfo and info and not info.isGatheringRecipe and not info.isDummyRecipe then
			local learned = info.learned and true or false
			if learned then
				anyLearned = true
			end
			local reagents, output, counts, made = ReadSchematic(recipeID, reagentTypeEnum)
			if #reagents > 0 then
				local grey = tonumber(info.maxTrivialLevel)
				recipes[recipeID] = {
					n = info.name,
					l = learned,
					s = CanRecipeSkillUp(info, difficultyEnum),
					-- Colour at the skill you had when scanned, as the game's
					-- enum: 0 orange, 1 yellow, 2 green, 3 grey.
					d = tonumber(info.relativeDifficulty),
					t = grey and grey > 0 and grey or nil,
					k = SkillLineFor(recipeID),
					c = CategoryName(info.categoryID),
					r = reagents, -- item IDs
					q = counts, -- item ID -> how many the recipe takes
					o = output,
					oq = made, -- how many it makes
				}
			end
		end
	end

	-- A window that's still loading reports nothing learned; keep the last
	-- good snapshot rather than replacing it with a half-empty one.
	if not anyLearned then
		return
	end

	local level, maxLevel = GetSkillRank()
	Materialist.Professions()[profKey] = {
		name = profName,
		recipes = recipes,
		skill = level,
		maxSkill = maxLevel,
		scannedAt = time(),
	}
	Materialist:SettingsChanged()
end
