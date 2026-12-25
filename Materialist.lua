Materialist = CreateFrame("Frame", "MaterialistEventFrame")

-- Key Bindings > AddOns (Bindings.xml)
BINDING_HEADER_MATERIALIST = "Materialist"
BINDING_NAME_MATERIALIST_TOGGLE = "Open or close the window"
BINDING_NAME_MATERIALIST_OPTIONS = "Open or close Options"

local DEFAULTS = {
	enabled = true, -- marks on bag slots
	tooltipHint = true,
	tooltipCounts = true, -- what your other characters hold, in tooltips
	tooltipQuests = true, -- which quests an item is for, in tooltips
	includeUntrained = true,
	-- Untrained recipes only keep materials if they go grey within this many
	-- points of your current skill; 0 means no limit.
	keepHorizon = 100,
	useAlts = true, -- "mail it to X" when another character needs an item
	includeBank = true,
	-- The game files a set of untrained recipes under its own "SEASON OF
	-- DISCOVERY" category; whether WoW Forever lets you learn them is unclear.
	includeSoD = false,
	ignoreNonMaterials = true,
	flagUnused = true,
	disableAtMax = true,
	maxSkill = 300,
	autoOpenAH = true,
	autoOpenMerchant = false,
	autoOpenMail = true, -- the mailer lives in the window
	autoOpenBank = true, -- so do the bank's Put / Take buttons
	-- ...only when there's something to do there: something to sell, mail,
	-- or put in or take out of the bank. Off: with few items marked Sell, it
	-- can mean the window hardly ever opens, which surprises.
	autoOpenWhenUseful = false,
	-- Leaving any of those closes the window, even one you opened yourself;
	-- without this it closes only if it opened itself there.
	closeOnLeave = false,
	scale = 1, -- the window's size; it can also be dragged taller or wider
	bankAlt = "", -- a character to send materials to; empty for none
	bankAltSends = { keep = true, safe = false, unused = false },
	-- A character to send unbound green-or-better weapons and armour to (an
	-- enchanter, say); empty for none.
	gearTo = "",
	borderMarks = false, -- corner icons unless this is on
	markNeeded = true, -- Needed items get their profession's icon
	markQuestItems = true,
	-- Flag items that sell for more at a vendor than on the AH, with prices
	-- from "auto" (the newest there is), "own", "AuctionMaster" or "Auctionator".
	markVendor = true,
	ahSource = "auto",
	-- At a vendor, no Sell button for items the AH pays more for.
	vendorGuard = true,
	-- Open clams and other <Right Click to Open> items as they reach your bags.
	autoOpenContainers = false,
	-- The window's look: "auto" (follows EllesmereUI's look if installed),
	-- "forever", "classic" or "ellesmere".
	skin = "auto",
	-- Border colours sit outside the item-quality palette (grey, white, green,
	-- blue, purple, orange, gold, heirloom cyan) so a border never reads as one.
	color = { 1, 0.3, 0.8, 0.55 }, -- pink: sell
	keepColor = { 0.1, 0.9, 0.8, 0.55 }, -- teal: keep for later
	filters = { safe = true, unused = true, alt = true, keep = true, needed = true, quest = true, hidden = false },
}

-- The first release's border colours were quality green and quest gold.
local OLD_COLORS = {
	color = { 0.15, 1, 0.3 },
	keepColor = { 1, 0.82, 0 },
}

local function SameRGB(a, b)
	for i = 1, 3 do
		if math.abs((a[i] or -1) - b[i]) > 0.001 then
			return false
		end
	end
	return true
end

local function Copy(v)
	if type(v) ~= "table" then
		return v
	end
	local t = {}
	for k, x in pairs(v) do
		t[k] = Copy(x)
	end
	return t
end

function Materialist.EnsureDB()
	MaterialistDB = MaterialistDB or {}
	local s = MaterialistDB.settings or {}
	MaterialistDB.settings = s
	for k, v in pairs(DEFAULTS) do
		if s[k] == nil then
			s[k] = Copy(v)
		end
	end
	for _, key in ipairs({ "filters", "bankAltSends" }) do
		for k, v in pairs(DEFAULTS[key]) do
			if s[key][k] == nil then
				s[key][k] = v
			end
		end
	end
	-- Opening at the mailbox used to be off by default; the mailer needs it.
	if not s.mailerIntroduced then
		s.mailerIntroduced = true
		s.autoOpenMail = true
	end
	for key, old in pairs(OLD_COLORS) do
		if SameRGB(s[key], old) then
			s[key] = Copy(DEFAULTS[key])
		end
	end
	s.excludedCats = s.excludedCats or {}
	s.altsOff = s.altsOff or {}
	s.autoOpenOnlyUseful = nil -- a 1.14.0 test build's name for autoOpenWhenUseful, on by default there
	MaterialistDB.overrides = MaterialistDB.overrides or {}
	MaterialistDB.alts = MaterialistDB.alts or {}
	MaterialistDB.chars = MaterialistDB.chars or {}
	MaterialistDB.ahPrices = MaterialistDB.ahPrices or {}
	-- Profession data used to be account-wide, which mixed one character's
	-- recipes into another's bags. It's per character now; the old shared copy
	-- predates recipe-level detail anyway, so it's dropped rather than moved.
	MaterialistDB.professions = nil
	MaterialistCharDB = MaterialistCharDB or {}
	MaterialistCharDB.professions = MaterialistCharDB.professions or {}
	-- Up to 1.8.1 a profession could be saved before the game named it, under
	-- ID 0. It showed as "?/?" and its out-of-date recipes still counted.
	for key in pairs(MaterialistCharDB.professions) do
		local id = tonumber(key)
		if not (id and id > 0) then
			MaterialistCharDB.professions[key] = nil
		end
	end
end

-- WoW Forever names are "First Surname". Depending on the game's
-- show-surname option, UnitName("player") gives the whole thing or just the
-- first name, so the surname is asked for on its own and joined on.
local function NameSeparator()
	local c = Constants and Constants.CharacterNameSeparatorConsts
	local sep = c and c.CHARACTERNAME_SURNAME_SEPARATOR
	return (type(sep) == "string" and sep ~= "") and sep or " "
end

function Materialist.PlayerName()
	local first, surname = (UnitNameUnmodified or UnitName)("player")
	if type(first) ~= "string" or first == "" then
		return nil
	end
	if type(surname) == "string" and surname ~= "" then
		local tail = NameSeparator() .. surname
		if first:sub(-#tail) ~= tail then
			first = first .. tail
		end
	end
	return first
end

function Materialist.FirstName(name)
	local at = name:find(NameSeparator(), 1, true)
	return at and name:sub(1, at - 1) or name
end

function Materialist.HasSurname(name)
	return name:find(NameSeparator(), 1, true) ~= nil
end

function Materialist.Professions()
	return MaterialistCharDB.professions
end

function Materialist:RefreshAll()
	Materialist:RefreshBags()
	Materialist:RefreshListPanel()
end

-- After anything that can change a verdict: a scan, a setting, an override.
function Materialist:SettingsChanged()
	Materialist.Invalidate()
	Materialist:RefreshAll()
end

local function Debounced(delay, fn)
	local pending = false
	return function()
		if pending then
			return
		end
		pending = true
		C_Timer.After(delay, function()
			pending = false
			fn()
		end)
	end
end

-- Recipe events fire several times in a row while a window opens or while
-- crafting; one scan per burst is enough.
local ScanSoon = Debounced(0.3, function()
	Materialist:ScanOpenProfession()
end)

-- Fires on every skill gain, weapon skills included.
local SkillsChangedSoon = Debounced(1, function()
	Materialist:SettingsChanged()
end)

local TRADE_EVENTS = {
	TRADE_SKILL_SHOW = true,
	TRADE_SKILL_LIST_UPDATE = true,
	TRADE_SKILL_DATA_SOURCE_CHANGED = true,
	TRADE_SKILL_UPDATE = true,
}
local AUTO_OPEN = {
	AUCTION_HOUSE_SHOW = "autoOpenAH",
	MERCHANT_SHOW = "autoOpenMerchant",
	MAIL_SHOW = "autoOpenMail",
}
local AUTO_CLOSE = { AUCTION_HOUSE_CLOSED = true, MERCHANT_CLOSED = true, MAIL_CLOSED = true }
local PLACE = { AUCTION_HOUSE_SHOW = "ah", MERCHANT_SHOW = "merchant", MAIL_SHOW = "mail" }

-- Forever doesn't send MAIL_CLOSED when you leave the mailbox (AuctionMaster
-- notes it, and EllesmereUI says the same of retail), so the game's "done
-- talking to this NPC" event counts as leaving too. Where both arrive, the
-- second changes nothing.
local LEFT = "PLAYER_INTERACTION_MANAGER_FRAME_HIDE"
local function LeftEvent(kind)
	local types = Enum and Enum.PlayerInteractionType
	if not (types and kind) then
		return nil
	end
	if kind == types.MailInfo then
		return "MAIL_CLOSED"
	elseif kind == types.Merchant then
		return "MERCHANT_CLOSED"
	elseif kind == types.Auctioneer then
		return "AUCTION_HOUSE_CLOSED"
	elseif kind == types.Banker or kind == types.CharacterBanker or kind == types.AccountBanker then
		return "BANKFRAME_CLOSED"
	end
end

-- Whether you're at the auction house. AUCTION_HOUSE_SHOW sets ahOpen; the
-- game's auction house window showing, or the game saying you're talking to
-- an auctioneer, count too, in case that event was missed.
function Materialist.IsAHOpen()
	if Materialist.ahOpen then
		return true
	end
	local frame = _G.AuctionHouseFrame
	if frame and frame.IsShown and frame:IsShown() then
		return true
	end
	local pim = _G.C_PlayerInteractionManager
	local kind = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Auctioneer
	if pim and pim.IsInteractingWithNpcOfType and kind then
		local ok, yes = pcall(pim.IsInteractingWithNpcOfType, kind)
		return ok and yes and true or false
	end
	return false
end
local BANK_EVENTS = { BANKFRAME_OPENED = true, BANKFRAME_CLOSED = true, PLAYERBANKSLOTS_CHANGED = true }
local QUEST_EVENTS = { QUEST_LOG_UPDATE = true, QUEST_ACCEPTED = true, QUEST_TURNED_IN = true, QUEST_REMOVED = true }

-- QUEST_LOG_UPDATE fires on every objective tick, and at other times with
-- nothing new: one read per burst, and nothing is redrawn unless your quests
-- changed. Handing one in always counts, as that can finish a quest that
-- never was in your log.
local questsMoved = false
local ReadQuestsSoon = Debounced(1, function()
	local changed = Materialist.ReadQuestLog() or questsMoved
	questsMoved = false
	if changed then
		Materialist:RefreshAll()
	end
end)

-- The bank's contents arrive a moment after it opens, so it's read again
-- then. Changes are read at once: the bank can't be read once it's closed.
local SnapshotBankSoon = Debounced(0.3, function()
	Materialist:SnapshotBank()
	Materialist.SaveCharacter()
	Materialist:RefreshListPanel()
end)


Materialist:RegisterEvent("PLAYER_LOGIN")
Materialist:SetScript("OnEvent", function(self, event, ...)
	if event == LEFT then
		event = LeftEvent(...)
		if not event then
			return
		end
	end
	if event == "PLAYER_LOGIN" then
		Materialist.loginAt = GetTime()
		Materialist.EnsureDB()
		if Materialist.PruneLearned then
			Materialist.PruneLearned()
		end
		-- Registering an event this client doesn't have errors, so each is
		-- tried on its own.
		local events = { "BAG_UPDATE_DELAYED", "SKILL_LINES_CHANGED", "QUEST_PROGRESS", LEFT }
		for _, set in ipairs({ TRADE_EVENTS, AUTO_OPEN, AUTO_CLOSE, BANK_EVENTS, QUEST_EVENTS }) do
			for e in pairs(set) do
				events[#events + 1] = e
			end
		end
		for _, e in ipairs(events) do
			pcall(self.RegisterEvent, self, e)
		end
		-- A file added by an update loads only when WoW starts; a /reload
		-- picks up changed files but not new ones.
		local missing = {}
		for _, file in ipairs({
			{ "Skin.lua", Materialist.Skin },
			{ "Open.lua", Materialist.Opener },
			{ "Quests.lua", Materialist.QuestsFor },
			{ "QuestData.lua", Materialist.QuestData },
		}) do
			if not file[2] then
				missing[#missing + 1] = file[1]
			end
		end
		if #missing > 0 then
			table.sort(missing)
			print(
				("|cff33ff99Materialist|r: it was updated while WoW was running, and its new files (%s) load only when WoW starts. Quit WoW and start it again; /reload isn't enough."):format(
					table.concat(missing, ", ")
				)
			)
		end
		-- Give the bag addon a moment to finish loading before hooking it.
		C_Timer.After(2, function()
			Materialist.ReadQuestItems()
			Materialist.ReadQuestLog()
			Materialist.SaveCharacter()
			Materialist:RefreshAll()
		end)
	elseif event == "BAG_UPDATE_DELAYED" then
		-- Bag addons repaint themselves on a bag change and call our hook, so
		-- just make sure we're hooked; the list reads bags itself, so it
		-- needs its own refresh.
		Materialist.ReadQuestItems()
		Materialist.EnsureHooked()
		Materialist:SnapshotBank()
		-- What this character holds, for the others' tooltips. The event
		-- already sums up a burst of changes, so it's read at once.
		Materialist.SaveCharacter()
		Materialist:RefreshListPanel()
	elseif event == "BANKFRAME_OPENED" then
		Materialist.bankOpen = true
		Materialist:SnapshotBank()
		SnapshotBankSoon()
		Materialist:AutoOpenPanel(MaterialistDB.settings.autoOpenBank and true or false, "bank")
		Materialist:RefreshListPanel()
	elseif event == "BANKFRAME_CLOSED" then
		Materialist.bankOpen = false
		Materialist:AutoClosePanel()
		Materialist:RefreshListPanel()
	elseif event == "PLAYERBANKSLOTS_CHANGED" then
		Materialist:SnapshotBank()
		Materialist:RefreshListPanel()
	elseif QUEST_EVENTS[event] then
		questsMoved = questsMoved or event ~= "QUEST_LOG_UPDATE"
		ReadQuestsSoon()
	elseif event == "QUEST_PROGRESS" then
		if Materialist.LearnFromHandIn then
			Materialist.LearnFromHandIn()
		end
	elseif event == "SKILL_LINES_CHANGED" then
		SkillsChangedSoon()
	elseif AUTO_OPEN[event] then
		if event == "MAIL_SHOW" then
			Materialist.mailOpen = true
		elseif event == "MERCHANT_SHOW" then
			Materialist.merchantOpen = true
		elseif event == "AUCTION_HOUSE_SHOW" then
			Materialist.ahOpen = true
		end
		Materialist:AutoOpenPanel(MaterialistDB.settings[AUTO_OPEN[event]] and true or false, PLACE[event])
		Materialist:RefreshListPanel()
	elseif AUTO_CLOSE[event] then
		if event == "MAIL_CLOSED" then
			Materialist.mailOpen = false
		elseif event == "MERCHANT_CLOSED" then
			Materialist.merchantOpen = false
		elseif event == "AUCTION_HOUSE_CLOSED" then
			Materialist.ahOpen = false
		end
		Materialist:AutoClosePanel()
		Materialist:RefreshListPanel()
	elseif TRADE_EVENTS[event] then
		ScanSoon()
	end
end)

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

local TOGGLES = {
	on = { "enabled", true, "bag marks on." },
	off = { "enabled", false, "bag marks off." },
	maxon = { "disableAtMax", true, "maxed professions are ignored." },
	maxoff = { "disableAtMax", false, "maxed professions count too." },
	untrainedon = { "includeUntrained", true, "recipes you haven't learned count, so their materials are kept." },
	untrainedoff = { "includeUntrained", false, "only recipes you know count now." },
	sodon = { "includeSoD", true, "Season of Discovery recipes you haven't learned count too." },
	sodoff = { "includeSoD", false, "Season of Discovery recipes you haven't learned are left out." },
	tooltipon = { "tooltipHint", true, "tooltip lines on." },
	tooltipoff = { "tooltipHint", false, "tooltip lines off." },
	vendoron = { "markVendor", true, "items a vendor pays more for than the auction house get a bag icon." },
	vendoroff = { "markVendor", false, "vendor bag icons off." },
	openon = { "autoOpenContainers", true, "clams and other containers open when they reach your bags." },
	openoff = { "autoOpenContainers", false, "containers stay shut until you open them." },
	icons = { "borderMarks", false, "bag marks are corner icons." },
	borders = { "borderMarks", true, "bag marks are coloured borders." },
}

local HELP = "/materialist (or /mats) opens the window. Also: options, reset (puts the window back in the middle), horizon <points>, on, off, icons, borders, maxon, maxoff, "
	.. "untrainedon, untrainedoff, sodon, sodoff, tooltipon, tooltipoff, vendoron, vendoroff, openon, openoff, opencheck, color r g b [a], keepcolor r g b [a], "
	.. "ahcheck (check AH prices, or stop), skin auto|modern|forever|classic|ellesmere|elvui, refresh, status, debug [recipe name]"

SLASH_MATERIALIST1 = "/materialist"
SLASH_MATERIALIST2 = "/mats"
SlashCmdList["MATERIALIST"] = function(msg)
	Materialist.EnsureDB()
	local settings = MaterialistDB.settings
	local cmd, rest = (msg or ""):match("^(%S*)%s*(.-)$")
	cmd = (cmd or ""):lower()

	local toggle = TOGGLES[cmd]
	if toggle then
		settings[toggle[1]] = toggle[2]
		Materialist:SettingsChanged()
		Say(toggle[3])
	elseif cmd == "" or cmd == "show" or cmd == "list" then
		Materialist:ToggleListPanel("items")
	elseif cmd == "opencheck" then
		if Materialist.OpenCheck then
			Materialist.OpenCheck()
		else
			Say("opening containers needs a file WoW hasn't loaded yet (Open.lua). Quit WoW and start it again; /reload isn't enough.")
		end
	elseif cmd == "options" or cmd == "config" then
		Materialist:ToggleListPanel("options")
	elseif cmd == "reset" then
		Materialist:ResetWindow()
		Say("the window is back in the middle of the screen, at its first size.")
	elseif cmd == "horizon" then
		local n = tonumber(rest)
		if n and n >= 0 then
			settings.keepHorizon = n
			Materialist:SettingsChanged()
			Say(n == 0 and "recipes you haven't learned keep their materials, however far off they are."
				or ("recipes you haven't learned keep their materials only if they go grey within %d points of your skill."):format(n))
		else
			Say("type /materialist horizon and a number of skill points, such as 100. 0 means no limit.")
		end
	elseif cmd == "color" or cmd == "keepcolor" then
		local target = cmd == "color" and settings.color or settings.keepColor
		local r, g, b, a = rest:match("^([%d.]+)%s+([%d.]+)%s+([%d.]+)%s*([%d.]*)")
		if r then
			target[1], target[2], target[3] = tonumber(r), tonumber(g), tonumber(b)
			if a ~= "" then
				target[4] = tonumber(a)
			end
			Materialist:RefreshAll()
			Say("color updated.")
		else
			Say(("type /materialist %s and three numbers from 0 to 1 for red, green and blue, such as 1 0.3 0.8. A fourth sets how solid it is."):format(cmd))
		end
	elseif cmd == "skin" then
		local Skin = Materialist.Skin
		local ALIASES = { automatic = "auto", wowforever = "forever", eui = "ellesmere", ellesmereui = "ellesmere", elv = "elvui" }
		local want = rest:lower():gsub("%s+", "")
		want = ALIASES[want] or want
		for _, choice in ipairs(Skin.CHOICES) do
			if choice == want then
				Skin.Set(choice)
				return
			end
		end
		Say(("window skin: %s. Choices: %s."):format(Skin.Label(settings.skin), table.concat(Skin.Offered(settings.skin), ", ")))
	elseif cmd == "ahcheck" then
		Materialist:CheckAHPrices()
	elseif cmd == "refresh" then
		Materialist.Invalidate()
		Materialist:RefreshBags(true)
		Materialist:RefreshListPanel()
		Say(("refreshed. %d bag slots found."):format(Materialist.BagButtonCount()))
	elseif cmd == "status" then
		Materialist:PrintStatus()
	elseif cmd == "debug" then
		Materialist:Debug(rest)
	else
		Say(HELP)
	end
end

function Materialist:PrintStatus()
	local s = MaterialistDB.settings
	local function OnOff(value)
		return value and "on" or "off"
	end
	local getVersion = C_AddOns and C_AddOns.GetAddOnMetadata or GetAddOnMetadata
	Say(("version %s."):format(getVersion and getVersion("Materialist", "Version") or "not known"))
	print(
		("  Bag icons: %s, on %d bag slots%s. Tooltip lines: %s%s."):format(
			OnOff(s.enabled),
			Materialist.BagButtonCount(),
			Materialist.BagButtonCount() == 0 and " (open your bags once)" or "",
			OnOff(s.tooltipHint),
			Materialist.tooltipHooked and "" or " (but this game's tooltips can't be read)"
		)
	)
	print(
		("  Recipes you haven't learned count: %s. Potions, gear and other non-materials ignored: %s. Unused trade goods pointed out: %s."):format(
			OnOff(s.includeUntrained),
			OnOff(s.ignoreNonMaterials),
			OnOff(s.flagUnused)
		)
	)
	print(("  Professions ignored at max skill: %s (%s)."):format(OnOff(s.disableAtMax), tostring(s.maxSkill)))
	print(
		("  At the auction house: %s. Items a vendor pays more for pointed out: %s. Auction prices from: %s."):format(
			Materialist.IsAHOpen() and "yes" or "no",
			OnOff(s.markVendor),
			Materialist.AHSourceLabel(s.ahSource)
		)
	)
	print("  " .. (Materialist.QuestListInfo and Materialist.QuestListInfo() or "quest list: not loaded, restart WoW"):gsub("^%l", string.upper))
	local any = false
	for _, prof in pairs(Materialist.Professions()) do
		if prof.recipes then
			any = true
			local learned, untrained = 0, 0
			for _, rec in pairs(prof.recipes) do
				if rec.l then
					learned = learned + 1
				else
					untrained = untrained + 1
				end
			end
			print(
				("  %s: skill %s/%s, %d recipes learned and %d not learned yet"):format(
					prof.name or "?",
					tostring(prof.skill),
					tostring(prof.maxSkill),
					learned,
					untrained
				)
			)
		end
	end
	if not any then
		print("  Nothing scanned yet on this character. Type /mats, then click Scan next to a profession.")
	end
	local c = Materialist.CountStatuses()
	print(("  Materials: %d needed, %d keep, %d sell, %d for your other characters"):format(c.needed, c.keep, c.safe, c.alt))
end

-- How the open profession's recipes split across sub-lines, to tell the
-- recipes this game really offers from leftovers in its data.
function Materialist:DebugSubLines(ids)
	local ts = C_TradeSkillUI
	local child = ts.GetChildProfessionInfo and ts.GetChildProfessionInfo()
	if child then
		print(
			("  Window shows: %s [%s], skill %s/%s"):format(
				tostring(child.professionName),
				tostring(child.professionID),
				tostring(child.skillLevel),
				tostring(child.maxSkillLevel)
			)
		)
	end
	local lines, order = {}, {}
	for _, id in ipairs(ids) do
		local okInfo, info = pcall(ts.GetRecipeInfo, id)
		local lineID, lineName
		if ts.GetTradeSkillLineForRecipe then
			local okLine, a, b = pcall(ts.GetTradeSkillLineForRecipe, id)
			if okLine then
				lineID, lineName = a, b
			end
		end
		local key = tostring(lineID)
		local l = lines[key]
		if not l then
			l = { name = lineName, total = 0, learned = 0, sourced = 0 }
			lines[key] = l
			order[#order + 1] = key
		end
		l.total = l.total + 1
		if okInfo and info then
			if info.learned then
				l.learned = l.learned + 1
			end
			l.sample = l.sample or info.name
		end
		if ts.GetRecipeSourceText then
			local okSrc, src = pcall(ts.GetRecipeSourceText, id)
			if okSrc and src and src ~= "" then
				l.sourced = l.sourced + 1
			end
		end
	end
	print("  Sub-lines:")
	for _, key in ipairs(order) do
		local l = lines[key]
		print(
			("    %s %s: %d recipes, %d learned, %d with source text (e.g. %s)"):format(
				key,
				tostring(l.name),
				l.total,
				l.learned,
				l.sourced,
				tostring(l.sample)
			)
		)
	end
end

function Materialist:Debug(query)
	local ts = C_TradeSkillUI
	print("|cff33ff99Materialist debug|r")
	print(
		("  C_TradeSkillUI=%s GetAllRecipeIDs=%s GetRecipeSchematic=%s GetCategoryInfo=%s"):format(
			tostring(ts ~= nil),
			tostring(ts and ts.GetAllRecipeIDs ~= nil),
			tostring(ts and ts.GetRecipeSchematic ~= nil),
			tostring(ts and ts.GetCategoryInfo ~= nil)
		)
	)
	print(
		("  GetProfessions=%s TooltipDataProcessor=%s MenuUtil=%s"):format(
			tostring(GetProfessions ~= nil),
			tostring(_G.TooltipDataProcessor ~= nil),
			tostring(_G.MenuUtil ~= nil)
		)
	)
	print(
		("  EnumerateFrames=%s  Bag slots found: %d"):format(
			tostring(EnumerateFrames ~= nil),
			Materialist.BagButtonCount()
		)
	)
	if not (ts and ts.GetAllRecipeIDs) then
		return
	end
	local ok, ids = pcall(ts.GetAllRecipeIDs)
	local count = ok and ids and #ids or 0
	print("  Open profession recipes: " .. count .. (count == 0 and " (open a profession and run this again)" or ""))
	if count > 0 then
		Materialist:DebugSubLines(ids)
	end

	-- With a name, dumps every recipe whose name contains it; without, the
	-- first untrained one. Used to find what the game reports for recipes
	-- that can't actually be learned in this game.
	local needle = query and query ~= "" and query:lower() or nil
	local shown = 0
	for _, id in ipairs(count > 0 and ids or {}) do
		local okInfo, info = pcall(ts.GetRecipeInfo, id)
		local match = okInfo and info and (needle and (info.name or ""):lower():find(needle, 1, true) or (not needle and not info.learned))
		if match then
			shown = shown + 1
			local fields = {}
			for k, v in pairs(info) do
				if type(v) ~= "table" then
					fields[#fields + 1] = k .. "=" .. tostring(v)
				end
			end
			table.sort(fields)
			print(("  Recipe %d: %s"):format(id, table.concat(fields, ", ")))
			if ts.GetRecipeSourceText then
				local okSrc, src = pcall(ts.GetRecipeSourceText, id)
				print("    source: " .. (okSrc and tostring(src) or ("error: " .. tostring(src))))
			end
			if ts.GetTradeSkillLineForRecipe then
				local okLine, lineID, lineName, parentID = pcall(ts.GetTradeSkillLineForRecipe, id)
				print(("    skill line: %s %s (parent %s)"):format(tostring(okLine and lineID), tostring(lineName), tostring(parentID)))
			end
			if shown >= (needle and 3 or 1) then
				break
			end
		end
	end
	if needle and shown == 0 and count > 0 then
		print("  No recipe in the open profession matches '" .. query .. "'.")
	end
end
