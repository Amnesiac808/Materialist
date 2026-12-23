-- The Materialist window. Items: what's in your bags with a Sell / Vendor /
-- Keep / Needed / Unused verdict; drag or click a row to pick the item up so it can
-- go straight onto the auction house, a mailbox or a vendor. Professions: each
-- crafting profession, scanned or not, with a button to open it. Options:
-- every setting, plus per-category control over which untrained recipes count.
-- Reads bags directly, so no bag or tooltip addon can get in its way.

local PANEL_W, PANEL_H = 460, 540
local MIN_H = 440 -- the shortest it can be dragged to (about 10 rows); it can grow taller and wider
-- Where the Items card stops above the bottom, leaving room for the two
-- lines of text under it, and for the mail or bank bar too when it shows.
local FOOT, FOOT_BAR = 50, 80
-- Each part of a page sits on a card: a title, a line under it, then its
-- contents.
local CARD_PAD = 10 -- inside each card, from its edges
local CARD_GAP = 10 -- between cards
local CARD_HEAD = 34 -- a card's title and the line under it
local ROW_H = 22
local PROF_H = 20
-- At a vendor every row keeps room for a Sell button on the right, so the
-- columns stay lined up whether or not a row has one.
local SELL_W, SELL_H = 38, 18
-- The same goes for the Delete button on what finished quests left behind.
local DELETE_W = 50
local SURE_FOR = 5 -- seconds the button waits for the second click
local SURE_FROM = 0.4 -- sooner than this is a double-click, not an answer
local SELLABLE = { safe = true, vendor = true, unused = true }

local STATUS_ORDER = { questdone = 1, questold = 2, vendor = 3, safe = 4, unused = 5, alt = 6, keep = 7, needed = 8 }
local STATUS_LABEL = {
	questdone = { "Done", 1, 0.45, 0.45 },
	questold = { "Quest?", 1, 0.8, 0.4 },
	vendor = { "Vendor", 0.15, 1, 0.3 },
	safe = { "Sell", 0.15, 1, 0.3 },
	unused = { "Unused", 0.15, 1, 0.3 },
	alt = { "Mail", 0.55, 0.75, 1 },
	keep = { "Keep", 1, 0.82, 0 },
	needed = { "Needed", 0.75, 0.75, 0.75 },
}
local FILTERS = {
	{
		"safe",
		"Sell",
		"Your recipes use these, but none of them give skill-ups any more. Also shows items a vendor pays more for than the auction house.",
	},
	{ "unused", "Unused", "Trade goods none of your professions use. These show once every profession is scanned." },
	{ "alt", "Mail", "This character doesn't need it, but another of yours on this realm does." },
	{ "keep", "Keep", "No recipe you know needs these now, but one you haven't learned yet will." },
	{ "needed", "Needed", "Recipes you know that still give skill-ups use these." },
	{ "quest", "Quest", "Quest items you've finished with (these can have a Delete button), or that aren't for a quest you have now." },
	{ "hidden", "Hidden", "Items you've hidden. Tick to see them again (dimmed), then right-click one to bring it back." },
}
-- Both quest verdicts share one filter; Vendor items show with Sell.
local FILTER_KEY = { questdone = "quest", questold = "quest", vendor = "safe" }
local OVERRIDES = {
	{ "sell", "Always Sell" },
	{ "keep", "Always Keep" },
	{ "hide", "Hide it from this list" },
}

local panel, itemsView, profsView, optionsView
local rows, profLines, catHeaders, catChecks = {}, {}, {}, {}
local searchText = ""
local visibleIDs = {} -- item IDs the list is showing, for "Everything the list shows"
local sellableShown = {} -- item IDs of shown rows with a Sell button, for Sell all
local autoOpened = false
local refreshQueued = false

local RefreshItems, RefreshOptions, RefreshMailBar, LayoutFilters, PlaceListBottom, OpenNameMenu

local Skin = Materialist.Skin

local function S()
	return MaterialistDB.settings
end

local function Text(parent, template)
	local fs = parent:CreateFontString(nil, "OVERLAY", template)
	Skin.Text(fs)
	return fs
end

local function MakeButton(parent, text, width)
	local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	b:SetSize(width, 22)
	b:SetText(text)
	Skin.Button(b)
	return b
end

-- Items / Options along the top.
local function MakeTab(parent, text, width)
	local b = CreateFrame("Button", nil, parent, "UIPanelButtonTemplate")
	b:SetSize(width, 22)
	b:SetText(text)
	Skin.Tab(b)
	return b
end

-- A card on parent with its title and the line under it. Anchor the card
-- itself (the texture returned) to place it; the title and line follow.
local function NewCard(parent, title)
	local card = Skin.Card(parent)
	card.title = Text(parent, "GameFontNormal")
	card.title:SetText(title)
	card.title:SetPoint("TOPLEFT", card, "TOPLEFT", CARD_PAD, -9)
	Skin.Heading(card.title)
	card.line = Skin.Divider(parent)
	card.line:SetPoint("TOPLEFT", card, "TOPLEFT", CARD_PAD, -28)
	card.line:SetPoint("TOPRIGHT", card, "TOPRIGHT", -CARD_PAD, -28)
	return card
end

local function SetCheckLabel(cb, text)
	cb.label:SetText(text)
	cb:SetHitRectInsets(0, -(cb.label:GetStringWidth() + 6), 0, 0)
end

-- cb.getter / cb.setter are assigned by the caller, so pooled checkboxes
-- can be pointed at a different setting each refresh.
local function CreateCheck(parent, label, tip)
	local cb = CreateFrame("CheckButton", nil, parent, "UICheckButtonTemplate")
	cb:SetSize(22, 22)
	cb.label = Text(cb, "GameFontHighlightSmall")
	cb.label:SetPoint("LEFT", cb, "RIGHT", 1, 0)
	Skin.Check(cb)
	SetCheckLabel(cb, label)
	cb.tip = tip
	cb:SetScript("OnClick", function(self)
		if self.setter then
			self.setter(self:GetChecked() and true or false)
		end
	end)
	cb:SetScript("OnEnter", function(self)
		if self.tip then
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self.label:GetText(), 1, 1, 1)
			GameTooltip:AddLine(self.tip, 0.9, 0.9, 0.9, true)
			GameTooltip:Show()
		end
	end)
	cb:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	return cb
end

----------------------------------------------------------------------------
-- Opening a profession window is a protected action on WoW Forever: addon
-- code can't do it, even from a click. Only a secure button casting the
-- profession's spell can, the same as clicking it in the spellbook. A window
-- that holds secure buttons can't be shown or hidden during combat, so rather
-- than putting them in this one, a single invisible secure button sits over
-- whichever Scan/Open button the mouse is on, outside combat only.
----------------------------------------------------------------------------
local SMELTING = 2656
local castOverlay

local function ProfessionSpell(skillLine, name)
	if skillLine == 186 then -- Mining's recipes are under Smelting
		local smelting = C_Spell and C_Spell.GetSpellName and C_Spell.GetSpellName(SMELTING)
		return smelting or (GetSpellInfo and GetSpellInfo(SMELTING)) or "Smelting"
	end
	return name
end

local function HideCastOverlay()
	if castOverlay and not InCombatLockdown() then
		castOverlay:Hide()
		castOverlay:ClearAllPoints()
	end
end

local function ShowCastOverlay(button)
	local spell = ProfessionSpell(button.skillLine, button.profName)
	if InCombatLockdown() or not spell then
		return
	end
	if not castOverlay then
		castOverlay = CreateFrame("Button", "MaterialistCastButton", UIParent, "SecureActionButtonTemplate")
		castOverlay:RegisterForClicks("AnyUp")
		castOverlay:SetAttribute("useOnKeyDown", false)
		castOverlay:SetAttribute("type", "spell")
		castOverlay:SetFrameStrata("DIALOG")
		castOverlay:SetScript("OnEnter", function(self)
			GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
			GameTooltip:SetText(self.label or "", 1, 1, 1)
			GameTooltip:AddLine("Opens the profession so Materialist can read its recipes.", 0.9, 0.9, 0.9, true)
			GameTooltip:Show()
		end)
		castOverlay:SetScript("OnLeave", function()
			GameTooltip:Hide()
			HideCastOverlay()
		end)
		-- Combat lockdown starts just after this event, so it's the last
		-- chance to put the button away.
		local watcher = CreateFrame("Frame")
		watcher:RegisterEvent("PLAYER_REGEN_DISABLED")
		watcher:SetScript("OnEvent", HideCastOverlay)
	end
	castOverlay.label = button.profName
	castOverlay:SetAttribute("spell", spell)
	castOverlay:ClearAllPoints()
	castOverlay:SetAllPoints(button)
	castOverlay:Show()
	castOverlay:GetScript("OnEnter")(castOverlay)
end

----------------------------------------------------------------------------
-- Items view
----------------------------------------------------------------------------
local function GetProfLine(i)
	local line = profLines[i]
	if line then
		return line
	end
	line = CreateFrame("Frame", nil, profsView.profBox)
	line:SetHeight(PROF_H)
	line:SetPoint("TOPLEFT", 0, -(i - 1) * PROF_H)
	line:SetPoint("RIGHT")
	line.icon = line:CreateTexture(nil, "ARTWORK")
	line.icon:SetSize(16, 16)
	line.icon:SetPoint("LEFT", 4, 0)
	Skin.Icon(line.icon)
	line.text = Text(line, "GameFontHighlightSmall")
	line.text:SetPoint("LEFT", line.icon, "RIGHT", 6, 0)
	line.open = MakeButton(line, "Scan", 56)
	line.open:SetHeight(18)
	line.open:SetPoint("RIGHT", -2, 0)
	line.open:SetScript("OnEnter", ShowCastOverlay)
	-- Only reached when the secure button couldn't be put over it.
	line.open:SetScript("OnClick", function()
		print("|cff33ff99Materialist|r: professions can't be opened during combat. Try again afterwards, or open it from your spellbook.")
	end)
	line.state = Text(line, "GameFontHighlightSmall")
	line.state:SetPoint("RIGHT", line.open, "LEFT", -8, 0)
	profLines[i] = line
	return line
end

local function RefreshProfessions()
	local list, known = Materialist.GetCraftingProfessions()
	local shown = #list
	for i, p in ipairs(list) do
		local line = GetProfLine(i)
		line.icon:SetTexture(p.icon or 134400)
		line.icon:Show()
		line.text:SetText(("%s  |cffaaaaaa%s/%s|r"):format(p.name or "?", tostring(p.rank or "?"), tostring(p.maxRank or "?")))
		local state
		if not p.scanned then
			state = "|cffff6060not scanned|r"
		elseif p.maxed then
			state = "|cff999999maxed|r"
		elseif p.rank and p.maxRank and p.rank >= p.maxRank then
			state = "|cffffd100train next rank|r"
		else
			state = "|cff33ff99scanned|r"
		end
		line.state:SetText(state)
		line.open.skillLine = p.skillLine
		line.open.profName = p.name
		line.open:SetText(p.scanned and "Open" or "Scan")
		line.open:Show()
		line:Show()
	end
	if shown == 0 then
		local line = GetProfLine(1)
		line.icon:Hide()
		line.text:SetText(known and "You haven't learned a crafting profession yet." or "Couldn't read your professions.")
		line.state:SetText("")
		line.open:Hide()
		line:Show()
		shown = 1
	end
	for i = shown + 1, #profLines do
		profLines[i]:Hide()
	end
	profsView.profBox:SetHeight(shown * PROF_H)
end

-- How many crafting professions still need a scan, and whether any has one.
local function Unscanned()
	local list = Materialist.GetCraftingProfessions()
	local n, any = 0, false
	for _, p in ipairs(list) do
		if p.scanned then
			any = true
		else
			n = n + 1
		end
	end
	return n, any, #list
end

local function OpenRowMenu(row)
	local itemID = row.itemID
	local current = MaterialistDB.overrides[itemID]
	local function Choose(value)
		return function()
			Materialist.SetOverride(itemID, value)
		end
	end
	if MenuUtil and MenuUtil.CreateContextMenu then
		MenuUtil.CreateContextMenu(row, function(_, root)
			for _, choice in ipairs(OVERRIDES) do
				local label = choice[2]
				if current == choice[1] then
					label = label .. " (chosen)"
				end
				root:CreateButton(label, Choose(choice[1]))
			end
			if current then
				root:CreateButton("Let Materialist decide again", Choose(nil))
			end
		end)
	else
		Materialist.SetOverride(itemID, current ~= "hide" and "hide" or nil)
	end
end

-- In place of the Sell button on an item the AH pays more for.
local function AHTagTooltip(self)
	local b = self.blocked
	if not b then
		return
	end
	local age = Materialist.AgeText(b.age)
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText("Worth more on the auction house", 1, 1, 1)
	GameTooltip:AddLine(
		("Vendor %s. AH %s, %s after its 5%% cut (%s%s)."):format(
			Materialist.CoinText(b.vendor),
			Materialist.CoinText(b.ah),
			Materialist.CoinText(b.net),
			b.source or "?",
			age and (", " .. age) or ""
		),
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine("So there's no Sell button for it here, and Sell all skips it.", 0.9, 0.9, 0.9, true)
	GameTooltip:AddLine("To sell it here anyway, untick \"Don't sell what the auction house pays more for\" in Options.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

local function SellButtonTooltip(self)
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	local _, count, copper = Materialist.SellStacks(self.row.itemID)
	GameTooltip:SetText(("Sell %d to the vendor"):format(count), 1, 1, 1)
	GameTooltip:AddLine(
		("For %s. Only what's in your bags; anything in the bank stays there."):format(Materialist.CoinText(copper)),
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine("Changed your mind? Buy it back from the vendor's Buyback tab.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

-- Delete: the first click asks "Sure?", the second one deletes. Moving the
-- mouse away or waiting too long takes the question back.
local asking -- { itemID, at }, while a button is asking

local function LabelDeleteButtons()
	for _, row in ipairs(rows) do
		row.delete:SetText(asking and asking.itemID == row.itemID and "|cffff6666Sure?|r" or "Delete")
	end
end

local function DeleteButtonTooltip(self)
	local itemID = self.row.itemID
	local stack, stacks, count = Materialist.StackToDelete(itemID)
	if not stack then
		GameTooltip:Hide()
		return
	end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetText(("Delete %s%s"):format(stack.link or "this", stack.count > 1 and (" x" .. stack.count) or ""), 1, 1, 1)
	if asking and asking.itemID == itemID then
		GameTooltip:AddLine("Click again to delete it. You can't undo this.", 1, 0.45, 0.45, true)
	else
		GameTooltip:AddLine("You've finished every quest this is known to be for.", 0.9, 0.9, 0.9, true)
		if stacks > 1 then
			GameTooltip:AddLine(("You have %d in %d stacks. The game deletes one stack at a time."):format(count, stacks), 0.9, 0.9, 0.9, true)
		end
		GameTooltip:AddLine("Click, then click again to confirm.", 0.7, 0.7, 0.7, true)
	end
	GameTooltip:Show()
end

local function StopAsking()
	if asking then
		asking = nil
		LabelDeleteButtons()
	end
end

local function DeleteButtonClick(self)
	local itemID = self.row.itemID
	if not itemID then
		return
	end
	if asking and asking.itemID == itemID then
		if GetTime() - asking.at >= SURE_FROM then
			StopAsking()
			GameTooltip:Hide()
			Materialist.DeleteStack(itemID)
		end
		return
	end
	local question = { itemID = itemID, at = GetTime() }
	asking = question
	LabelDeleteButtons()
	DeleteButtonTooltip(self)
	C_Timer.After(SURE_FOR, function()
		if asking == question then
			StopAsking()
			if GameTooltip:IsOwned(self) then
				DeleteButtonTooltip(self)
			end
		end
	end)
end

local function GetRow(i)
	local row = rows[i]
	if row then
		return row
	end
	local content = itemsView.content
	row = CreateFrame("Button", nil, content)
	row:SetHeight(ROW_H)
	row:SetPoint("TOPLEFT", content, "TOPLEFT", 0, -(i - 1) * ROW_H)
	row:SetPoint("RIGHT", content, "RIGHT")
	row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	row:RegisterForDrag("LeftButton")

	local hl = row:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.08)

	row.icon = row:CreateTexture(nil, "ARTWORK")
	row.icon:SetSize(18, 18)
	row.icon:SetPoint("LEFT", 2, 0)
	Skin.Icon(row.icon)

	row.sell = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
	row.sell:SetSize(SELL_W, SELL_H)
	row.sell:SetPoint("RIGHT", -2, 0)
	if row.sell.SetNormalFontObject then
		row.sell:SetNormalFontObject("GameFontNormalSmall")
		row.sell:SetHighlightFontObject("GameFontHighlightSmall")
	end
	row.sell:SetText("Sell")
	Skin.Button(row.sell, true)
	row.sell.row = row
	row.sell:SetScript("OnClick", function(self)
		if self.row.itemID then
			Materialist:SellItem(self.row.itemID)
		end
	end)
	row.sell:SetScript("OnEnter", SellButtonTooltip)
	row.sell:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	row.sell:Hide()

	row.ahTag = CreateFrame("Frame", nil, row)
	row.ahTag:SetSize(SELL_W, SELL_H)
	row.ahTag:SetPoint("RIGHT", -2, 0)
	row.ahTag:EnableMouse(true)
	local tag = Text(row.ahTag, "GameFontDisableSmall")
	tag:SetPoint("CENTER")
	tag:SetText("AH")
	row.ahTag:SetScript("OnEnter", AHTagTooltip)
	row.ahTag:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)
	row.ahTag:Hide()

	row.delete = CreateFrame("Button", nil, row, "UIPanelButtonTemplate")
	row.delete:SetSize(DELETE_W, SELL_H)
	row.delete:SetPoint("RIGHT", -2, 0)
	if row.delete.SetNormalFontObject then
		row.delete:SetNormalFontObject("GameFontNormalSmall")
		row.delete:SetHighlightFontObject("GameFontHighlightSmall")
	end
	row.delete:SetText("Delete")
	Skin.Button(row.delete, true)
	row.delete.row = row
	row.delete:SetScript("OnClick", DeleteButtonClick)
	row.delete:SetScript("OnEnter", DeleteButtonTooltip)
	row.delete:SetScript("OnLeave", function()
		StopAsking()
		GameTooltip:Hide()
	end)
	row.delete:Hide()

	row.status = Text(row, "GameFontNormalSmall")
	row.status:SetPoint("RIGHT", -4, 0)
	row.status:SetWidth(76)
	row.status:SetJustifyH("RIGHT")

	row.count = Text(row, "GameFontHighlightSmall")
	row.count:SetPoint("RIGHT", row.status, "LEFT", -6, 0)
	row.count:SetWidth(40)
	row.count:SetJustifyH("RIGHT")

	row.name = Text(row, "GameFontHighlightSmall")
	row.name:SetPoint("LEFT", row.icon, "RIGHT", 6, 0)
	row.name:SetPoint("RIGHT", row.count, "LEFT", -6, 0)
	row.name:SetJustifyH("LEFT")
	row.name:SetWordWrap(false)

	row:SetScript("OnClick", function(self, button)
		if not self.itemID then
			return
		end
		if button == "RightButton" then
			OpenRowMenu(self)
		elseif IsModifiedClick("CHATLINK") and self.link then
			ChatEdit_InsertLink(self.link)
		elseif CursorHasItem() then
			ClearCursor()
		elseif self.bag then
			C_Container.PickupContainerItem(self.bag, self.slot)
		end
	end)
	row:SetScript("OnDragStart", function(self)
		if self.bag and not CursorHasItem() then
			C_Container.PickupContainerItem(self.bag, self.slot)
		end
	end)
	row:SetScript("OnEnter", function(self)
		if not self.itemID then
			return
		end
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		if self.bag then
			GameTooltip:SetBagItem(self.bag, self.slot)
		else
			GameTooltip:SetItemByID(self.itemID)
		end
		if self.keepReason then
			GameTooltip:AddLine(("There's no Delete button for this because %s."):format(self.keepReason), 0.7, 0.7, 0.7, true)
		end
		GameTooltip:Show()
	end)
	row:SetScript("OnLeave", function()
		GameTooltip:Hide()
	end)

	rows[i] = row
	return row
end

local function ItemName(it)
	local name = it.link and it.link:match("%[(.-)%]")
	if not name and C_Item and C_Item.GetItemNameByID then
		name = C_Item.GetItemNameByID(it.itemID)
	end
	return name or ("Item " .. it.itemID)
end

local CoinText = Materialist.CoinText
local SellPrice = Materialist.VendorPrice

-- One entry per distinct item with a verdict, stacks summed. Remembers an
-- unlocked stack to pick up, so a stack already sitting in the AH sell slot
-- (locked) doesn't make the row unusable.
local Containers = Materialist.Containers

-- Remembers what's in the bank while it's open, so the list can still show
-- it after you've walked away. Only read while the bank is open: once it
-- closes the game reports it empty, and up to 1.9.0 a late read saved that
-- over the real contents. A bank with no slots at all can't be read yet, so
-- the last good copy is kept.
function Materialist:SnapshotBank()
	if not Materialist.bankOpen then
		return
	end
	local _, bank = Containers()
	local items, slots = {}, 0
	for _, bag in ipairs(bank) do
		local n = C_Container.GetContainerNumSlots(bag) or 0
		slots = slots + n
		for slot = 1, n do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID then
				local rec = items[info.itemID]
				if not rec then
					rec = { c = 0, l = info.hyperlink, i = info.iconFileID, q = info.quality }
					items[info.itemID] = rec
				end
				rec.c = rec.c + (info.stackCount or 1)
			end
		end
	end
	if slots > 0 then
		MaterialistCharDB.bank = { at = time(), items = items }
	end
end

local function NewItem(byID, list, itemID, link, icon, quality)
	local it = byID[itemID]
	if it ~= nil then
		return it
	end
	local status, entry, overridden = Materialist.GetItemStatus(itemID)
	if Materialist.VendorVerdict(itemID, link, status) then
		status, entry = "vendor", nil
	end
	if not status then
		byID[itemID] = false
		return false
	end
	it = {
		itemID = itemID,
		count = 0,
		bank = 0,
		link = link,
		icon = icon,
		quality = quality,
		status = status,
		entry = entry,
		overridden = overridden,
		hidden = Materialist.IsHidden(itemID),
	}
	byID[itemID] = it
	list[#list + 1] = it
	return it
end

-- Which stack a row picks up: an unlocked one in your bags first, then an
-- unlocked one in an open bank. A locked stack (already sitting in the AH sell
-- slot or a mail) is the last resort.
local function Offer(it, bag, slot, info, inBags)
	local rank = (info.isLocked and 0 or 2) + (inBags and 1 or 0)
	if not it.pickRank or rank > it.pickRank then
		it.bag, it.slot, it.pickRank = bag, slot, rank
	end
end

local function ReadContainers(byID, list, bags, inBags)
	for _, bag in ipairs(bags) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			local it = info
				and info.itemID
				and NewItem(byID, list, info.itemID, info.hyperlink, info.iconFileID, info.quality)
			if it then
				local n = info.stackCount or 1
				if inBags then
					it.count = it.count + n
				else
					it.bank = it.bank + n
				end
				it.opens = it.opens or info.hasLoot
				Offer(it, bag, slot, info, inBags)
			end
		end
	end
end

-- One entry per item with a verdict: stacks summed, bank counted separately.
-- Returns the list and, when the bank came from memory, when it was seen.
local function CollectItems()
	local byID, list = {}, {}
	local bags, bank = Containers()
	ReadContainers(byID, list, bags, true)
	local bankSeen
	if S().includeBank then
		if Materialist.bankOpen then
			ReadContainers(byID, list, bank, false)
		elseif MaterialistCharDB.bank then
			bankSeen = MaterialistCharDB.bank.at
			for itemID, rec in pairs(MaterialistCharDB.bank.items) do
				local it = NewItem(byID, list, itemID, rec.l, rec.i, rec.q)
				if it then
					it.bank = it.bank + rec.c
				end
			end
		end
	end
	return list, bankSeen
end

local function EmptyMessage()
	for _, prof in pairs(Materialist.Professions()) do
		if prof.recipes then
			return "Nothing in your bags matches these filters."
		end
	end
	return "Nothing scanned yet. Open the Professions tab and click Scan next to each one."
end

-- The search box, then the filter ticks, run left to right and wrap onto
-- another line when the window is too narrow for them. A line under them
-- separates them from the list.
local FILTER_LINE = 24
local SEARCH_W = 150
function LayoutFilters()
	local v = itemsView
	local maxW = v:GetWidth()
	if not maxW or maxW <= 0 then
		maxW = PANEL_W - 24
	end
	maxW = maxW - 2 * CARD_PAD + 8
	-- x counts from the ticks' left edge, 4 left of where their boxes show;
	-- the search box draws its frame 5 left of itself.
	v.search:ClearAllPoints()
	v.search:SetPoint("TOPLEFT", v, "TOPLEFT", CARD_PAD + 5, -CARD_HEAD - 1)
	local x, line = 9 + SEARCH_W + 12, 0
	for _, cb in ipairs(v.filters) do
		local w = 22 + (cb.label:GetStringWidth() or 0) + 12
		if x > 0 and x + w > maxW then
			x, line = 0, line + 1
		end
		cb:ClearAllPoints()
		cb:SetPoint("TOPLEFT", v, "TOPLEFT", CARD_PAD - 4 + x, -CARD_HEAD - line * FILTER_LINE)
		x = x + w
	end
	local under = -CARD_HEAD - (line + 1) * FILTER_LINE - 2
	v.filterLine:ClearAllPoints()
	v.filterLine:SetPoint("TOPLEFT", v, "TOPLEFT", CARD_PAD, under)
	v.filterLine:SetPoint("TOPRIGHT", v, "TOPRIGHT", -CARD_PAD, under)
	v.scroll:SetPoint("TOPLEFT", v, "TOPLEFT", CARD_PAD - 4, under - 6)
end

RefreshItems = function()
	local f = S().filters
	local visible, value, counts = {}, 0, {}
	local items, bankSeen = CollectItems()
	for _, it in ipairs(items) do
		it.name = ItemName(it)
		local key = it.hidden and "hidden" or (FILTER_KEY[it.status] or it.status)
		local matches = searchText == "" or it.name:lower():find(searchText, 1, true) ~= nil
		if matches then
			counts[key] = (counts[key] or 0) + 1
		end
		if matches and f[key] then
			visible[#visible + 1] = it
			if (it.status == "safe" or it.status == "unused" or it.status == "vendor") and not it.hidden then
				value = value + SellPrice(it.itemID) * (it.count + it.bank)
			end
		end
	end
	-- Each filter says how many items it has, matching the search if any.
	for _, cb in ipairs(itemsView.filters) do
		cb:SetChecked(cb.getter() and true or false)
		local n = counts[cb.key] or 0
		SetCheckLabel(cb, cb.name .. (n > 0 and (" |cff999999" .. n .. "|r") or ""))
	end
	LayoutFilters()
	visibleIDs = {}
	for _, it in ipairs(visible) do
		visibleIDs[it.itemID] = true
	end
	table.sort(visible, function(a, b)
		if a.status ~= b.status then
			return STATUS_ORDER[a.status] < STATUS_ORDER[b.status]
		end
		return a.name < b.name
	end)

	local content = itemsView.content
	local width = itemsView.scroll:GetWidth()
	if width and width > 0 then
		content:SetWidth(width)
	end
	local atVendor = Materialist.AtVendor()
	local buttonRoom = atVendor and SELL_W or 0
	for _, it in ipairs(visible) do
		if it.status == "questdone" and it.count > 0 and not it.hidden and Materialist.KeepReason then
			it.keepReason = Materialist.KeepReason(it.itemID, it.opens)
			it.canDelete = not it.keepReason
			buttonRoom = it.canDelete and math.max(buttonRoom, DELETE_W) or buttonRoom
		end
	end
	local statusRight = buttonRoom > 0 and -(buttonRoom + 6) or -4
	sellableShown = {}
	for i, it in ipairs(visible) do
		local row = GetRow(i)
		row.status:ClearAllPoints()
		row.status:SetPoint("RIGHT", statusRight, 0)
		local canSell = atVendor and SELLABLE[it.status] and it.count > 0 and not it.hidden and SellPrice(it.itemID) > 0
		local blocked = canSell and Materialist.SellBlocked(it.itemID, it.link) or nil
		row.sell:SetShown((canSell and not blocked) and true or false)
		row.ahTag:SetShown(blocked and true or false)
		row.ahTag.blocked = blocked
		if canSell and not blocked then
			sellableShown[#sellableShown + 1] = it.itemID
		end
		row.itemID, row.bag, row.slot, row.link = it.itemID, it.bag, it.slot, it.link
		row.keepReason = it.keepReason
		row.delete:SetShown(it.canDelete and true or false)
		row.icon:SetTexture(it.icon)
		row.icon:Show()
		row.name:SetText(it.bank > 0 and ("%s |cff888888+%d in bank|r"):format(it.name, it.bank) or it.name)
		local qc = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[it.quality or 1]
		if qc then
			row.name:SetTextColor(qc.r, qc.g, qc.b)
		else
			row.name:SetTextColor(1, 1, 1)
		end
		row.count:SetText(it.count > 0 and ("x" .. it.count) or "")
		local label = STATUS_LABEL[it.status]
		local icon = Materialist.InlineIcon(it.status, 14, it.entry)
		row.status:SetText((icon ~= "" and icon .. " " or "") .. label[1] .. (it.overridden and "*" or ""))
		row.status:SetTextColor(label[2], label[3], label[4])
		row:SetAlpha(it.hidden and 0.45 or 1)
		row:Show()
	end
	for i = #visible + 1, #rows do
		rows[i]:Hide()
	end
	LabelDeleteButtons()
	if #visible == 0 then
		local row = GetRow(1)
		row.itemID, row.bag, row.slot, row.link = nil, nil, nil, nil
		row.keepReason = nil
		row.sell:Hide()
		row.ahTag:Hide()
		row.delete:Hide()
		row.icon:Hide()
		row.name:SetText(EmptyMessage())
		row.name:SetTextColor(0.7, 0.7, 0.7)
		row.count:SetText("")
		row.status:SetText("")
		row:SetAlpha(1)
		row:Show()
	end
	content:SetHeight(math.max(1, #visible) * ROW_H)

	local count = ("%d item%s"):format(#visible, #visible == 1 and "" or "s")
	if bankSeen then
		count = count .. ", bank as of " .. date("%d %b", bankSeen)
	end
	itemsView.countText:SetText(count)
	itemsView.value:SetText(
		"Vendor value: " .. (value > 0 and CoinText(value) or "nothing") .. "  |cff999999(Sell, Vendor and Unused)|r"
	)
	RefreshMailBar()
end

function PlaceListBottom(above)
	local v = itemsView
	v.card:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", 0, above)
	v.scroll:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", -(CARD_PAD + 2 + Skin.BarRoom()), above + 6)
end

-- One card: its title with the count beside it; the search box and the
-- filter ticks; a line; then the list. Under it, the vendor value and a
-- line of help; at the mailbox, bank or a vendor, a bar of buttons too.
local function BuildItemsView()
	local v = CreateFrame("Frame", nil, panel)
	local side, bottom = Skin.Margins()
	v:SetPoint("TOPLEFT", side, -58)
	v:SetPoint("BOTTOMRIGHT", -side, bottom)
	itemsView = v

	v.card = NewCard(v, "Your items")
	v.card:SetPoint("TOPLEFT")

	v.countText = Text(v, "GameFontDisableSmall")
	v.countText:SetPoint("LEFT", v.card.title, "RIGHT", 8, 0)

	local search = CreateFrame("EditBox", nil, v, "SearchBoxTemplate")
	search:SetSize(SEARCH_W, 20)
	search:SetPoint("TOPLEFT", v, "TOPLEFT", CARD_PAD + 5, -CARD_HEAD - 1)
	search:SetAutoFocus(false)
	Skin.EditBox(search)
	search:HookScript("OnTextChanged", function(self)
		searchText = (self:GetText() or ""):lower()
		RefreshItems()
	end)
	v.search = search

	v.filters = {}
	for _, def in ipairs(FILTERS) do
		local key = def[1]
		local cb = CreateCheck(v, def[2], def[3])
		cb.getter = function()
			return S().filters[key]
		end
		cb.setter = function(val)
			S().filters[key] = val
			RefreshItems()
		end
		cb.key, cb.name = key, def[2]
		v.filters[#v.filters + 1] = cb
	end
	v.filterLine = Skin.Divider(v)

	local scroll = CreateFrame("ScrollFrame", "MaterialistItemsScroll", v, "UIPanelScrollFrameTemplate")
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(PANEL_W - 60, ROW_H)
	scroll:SetScrollChild(content)
	v.scroll, v.content = scroll, content
	Skin.ScrollFrame(scroll, true)
	PlaceListBottom(FOOT)
	LayoutFilters()

	v.value = Text(v, "GameFontHighlightSmall")
	v.value:SetPoint("BOTTOMLEFT", 4, 24)
	v.hint = Text(v, "GameFontDisableSmall")
	v.hint:SetPoint("BOTTOMLEFT", 4, 6)
	v.hint:SetPoint("RIGHT", v, "RIGHT", -18, 0) -- clear of the resize corner
	v.hint:SetJustifyH("LEFT")
	v.hint:SetWordWrap(false)
	v.hint:SetText("Click an item to pick it up, shift-click to link it, right-click for more.")

	-- At the mailbox: one button per character you have items for. At the
	-- bank: Put in bank / Take from bank.
	v.mailBar = CreateFrame("Frame", nil, v)
	v.mailBar:SetPoint("BOTTOMLEFT", 0, 46)
	v.mailBar:SetPoint("BOTTOMRIGHT", -2, 46)
	v.mailBar:SetHeight(24)
	v.mailBar:Hide()
	v.mailButtons = {}
end

-- Professions: a card listing each crafting profession, with a note under it.
local function BuildProfessionsView()
	local v = CreateFrame("Frame", nil, panel)
	local side, bottom = Skin.Margins()
	v:SetPoint("TOPLEFT", side, -58)
	v:SetPoint("BOTTOMRIGHT", -side, bottom)
	v:Hide()
	profsView = v

	v.profBox = CreateFrame("Frame", nil, v)
	v.profBox:SetPoint("TOPLEFT", v, "TOPLEFT", CARD_PAD - 4, -CARD_HEAD)
	v.profBox:SetPoint("TOPRIGHT", v, "TOPRIGHT", -(CARD_PAD - 2), -CARD_HEAD)
	v.profBox:SetHeight(PROF_H)
	v.card = NewCard(v, "Your professions")
	v.card:SetPoint("TOPLEFT")
	v.card:SetPoint("BOTTOMRIGHT", v.profBox, "BOTTOMRIGHT", CARD_PAD - 2, -8)

	v.note = Text(v, "GameFontDisableSmall")
	v.note:SetJustifyH("LEFT")
	v.note:SetPoint("TOPLEFT", v.profBox, "BOTTOMLEFT", 4, -20)
	v.note:SetPoint("RIGHT", v, "RIGHT", -4, 0)
	v.note:SetText(
		"Scan each profession once and Materialist knows its recipes. After that, opening a profession's window scans it again, so new recipes are picked up as you learn them. To count your other characters' professions too, log in on each one and scan there."
	)
end

local MAX_MAIL_BUTTONS = 4
local BAR_GAP = 4

local function Plural(n, word)
	return ("%d %s%s"):format(n, word, n == 1 and "" or "s")
end

-- Sized to its text, so a long name never spills out of the button.
local function FitButton(b, minWidth)
	local w = b.GetTextWidth and b:GetTextWidth() or 0
	b:SetWidth(math.max(minWidth, w + 24))
end

-- On the buttons: first names, unless two of the targets share one. The
-- tooltip and the To: box get the full "First Surname".
local function MailLabels(targets)
	local seen, clash = {}, false
	for _, t in ipairs(targets) do
		-- A character with both a Mail and a BoE button isn't a clash.
		local first, full = Materialist.FirstName(t.name):lower(), t.name:lower()
		clash = clash or (seen[first] ~= nil and seen[first] ~= full)
		seen[first] = full
	end
	local labels = {}
	for i, t in ipairs(targets) do
		labels[i] = clash and t.name or Materialist.FirstName(t.name)
	end
	return labels
end

local function MailButtonTooltip(self)
	local t = self.target
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText((t.gear and "Mail unbound gear to %s" or "Mail to %s"):format(t.name), 1, 1, 1)
	if t.gear then
		GameTooltip:AddLine("Weapons and armour, green or better, that aren't soulbound.", 0.7, 0.7, 0.7, true)
	end
	local shown = 0
	for _, stack in ipairs(t.stacks) do
		if shown == 8 then
			GameTooltip:AddLine(("+%d more"):format(#t.stacks - shown), 0.7, 0.7, 0.7)
			break
		end
		GameTooltip:AddLine(stack.link or ("item " .. stack.itemID), 1, 1, 1)
		shown = shown + 1
	end
	GameTooltip:AddLine("Click to fill in the name and attach these (up to 12), then press Send.", 0.9, 0.9, 0.9, true)
	GameTooltip:Show()
end

-- The bank menus: one entry per verdict that has stacks on the "from" side.
local MOVE_GROUPS = {
	{ "safe", "Sell" },
	{ "unused", "Unused" },
	{ "alt", "Mail" },
	{ "keep", "Keep" },
	{ "needed", "Needed" },
	{ "quest", "Quest" },
}

local function GroupMatcher(key)
	return function(itemID, status)
		return (FILTER_KEY[status] or status) == key and not Materialist.IsHidden(itemID)
	end
end

local function ShownMatcher(itemID)
	return visibleIDs[itemID] == true
end

local function OpenBankMenu(owner, direction)
	local function Move(match)
		return function()
			Materialist:MoveStacks(direction, Materialist.BankStacks(direction, match))
		end
	end
	if not (MenuUtil and MenuUtil.CreateContextMenu) then
		Move(ShownMatcher)()
		return
	end
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle(direction == "put" and "Put into the bank" or "Take out of the bank")
		local any = false
		for _, g in ipairs(MOVE_GROUPS) do
			local match = GroupMatcher(g[1])
			local n = #Materialist.BankStacks(direction, match)
			if n > 0 then
				any = true
				root:CreateButton(("%s (%s)"):format(g[2], Plural(n, "stack")), Move(match))
			end
		end
		local n = #Materialist.BankStacks(direction, ShownMatcher)
		if n > 0 then
			any = true
			root:CreateButton(("Everything the list shows (%s)"):format(Plural(n, "stack")), Move(ShownMatcher))
		end
		if not any then
			root:CreateTitle(direction == "put" and "Nothing in your bags to put away" or "Nothing in the bank to take out")
		end
	end)
end

local BANK_TIPS = {
	put = { "Put in bank", "Pick a group, such as Keep, and every stack of it in your bags goes into the bank." },
	take = { "Take from bank", "Pick a group, such as Sell, and every stack of it in the bank comes out into your bags." },
}

local function BankButtonTooltip(self)
	local tip = BANK_TIPS[self.direction]
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText(tip[1], 1, 1, 1)
	GameTooltip:AddLine(tip[2], 0.9, 0.9, 0.9, true)
	GameTooltip:AddLine("Items you've hidden from the list stay where they are.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

local function HideTooltip()
	GameTooltip:Hide()
end

local function AHButtonTooltip(self)
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText("Check AH prices", 1, 1, 1)
	GameTooltip:AddLine(
		"Looks up each item in your bags you could sell, about one a second, and points out the ones a vendor pays more for. Click again to stop.",
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine("It skips items you're keeping and anything checked in the last 10 minutes.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

local function SellAllTooltip(self)
	local stacks, copper = Materialist.SellAllSummary(sellableShown)
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText("Sell all", 1, 1, 1)
	GameTooltip:AddLine(
		("Sells everything in the list that has a Sell button: %s from your bags, for %s."):format(Plural(stacks, "stack"), CoinText(copper)),
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine(
		"It follows the list's filters and search, so untick Unused first if you want to keep those. Items worth more on the auction house stay in your bags. Over 12 stacks it asks first, because the Buyback tab only holds your last 12.",
		0.7,
		0.7,
		0.7,
		true
	)
	GameTooltip:Show()
end

local function BankButton(direction, label)
	local b = MakeButton(itemsView.mailBar, label, 120)
	b.direction = direction
	FitButton(b, 120)
	b:SetScript("OnClick", function(self)
		OpenBankMenu(self, direction)
	end)
	b:SetScript("OnEnter", BankButtonTooltip)
	b:SetScript("OnLeave", HideTooltip)
	return b
end

function RefreshMailBar()
	local v = itemsView
	local targets = Materialist.mailOpen and Materialist.MailTargets() or {}
	local labels = MailLabels(targets)
	local room = v.mailBar:GetWidth() or 0
	local x, shown = 0, 0
	for i = 1, math.min(#targets, MAX_MAIL_BUTTONS) do
		local b = v.mailButtons[i]
		if not b then
			b = MakeButton(v.mailBar, "", 100)
			b:SetScript("OnClick", function(self)
				Materialist:FillMail(self.target)
			end)
			b:SetScript("OnEnter", MailButtonTooltip)
			b:SetScript("OnLeave", HideTooltip)
			v.mailButtons[i] = b
		end
		b.target = targets[i]
		b:SetText((targets[i].gear and "BoE to %s (%d)" or "Mail %s (%d)"):format(labels[i], #targets[i].stacks))
		FitButton(b, 100)
		if i > 1 and room > 0 and x + b:GetWidth() > room then
			break
		end
		b:ClearAllPoints()
		b:SetPoint("LEFT", v.mailBar, "LEFT", x, 0)
		b:Show()
		x = x + b:GetWidth() + BAR_GAP
		shown = i
	end
	for i = shown + 1, #v.mailButtons do
		v.mailButtons[i]:Hide()
	end

	local bank = shown == 0 and Materialist.bankOpen
	if bank and not v.putButton then
		v.putButton = BankButton("put", "Put in bank")
		v.putButton:SetPoint("LEFT", v.mailBar, "LEFT", 0, 0)
		v.takeButton = BankButton("take", "Take from bank")
		v.takeButton:SetPoint("LEFT", v.putButton, "RIGHT", BAR_GAP, 0)
	end
	if v.putButton then
		local busy = Materialist.IsMoving()
		for _, b in ipairs({ v.putButton, v.takeButton }) do
			b:SetShown(bank)
			b:SetEnabled(not busy)
		end
	end

	local ah = shown == 0 and not bank and Materialist.IsAHOpen() and S().markVendor
	if ah and not v.atAH then
		-- AuctionMaster's bar along the bottom of the auction house sits above
		-- ordinary windows; bring this one in front of it.
		panel:Raise()
	end
	v.atAH = ah
	if ah and not v.ahButton then
		v.ahButton = MakeButton(v.mailBar, "Check AH prices", 140)
		v.ahButton:SetPoint("LEFT", v.mailBar, "LEFT", 0, 0)
		v.ahButton:SetScript("OnClick", function()
			Materialist:CheckAHPrices()
		end)
		v.ahButton:SetScript("OnEnter", AHButtonTooltip)
		v.ahButton:SetScript("OnLeave", HideTooltip)
	end
	if v.ahButton then
		local done, total = Materialist.AHCheckProgress()
		v.ahButton:SetText(done and ("Stop checking (%d/%d)"):format(math.min(done + 1, total), total) or "Check AH prices")
		FitButton(v.ahButton, 140)
		v.ahButton:SetShown(ah and true or false)
	end

	local vendor = shown == 0 and not bank and not ah and Materialist.AtVendor()
	if vendor and not v.sellAllButton then
		v.sellAllButton = MakeButton(v.mailBar, "Sell all", 120)
		v.sellAllButton:SetPoint("LEFT", v.mailBar, "LEFT", 0, 0)
		v.sellAllButton:SetScript("OnClick", function()
			Materialist:SellAll(sellableShown)
		end)
		v.sellAllButton:SetScript("OnEnter", SellAllTooltip)
		v.sellAllButton:SetScript("OnLeave", HideTooltip)
	end
	if v.sellAllButton then
		v.sellAllButton:SetText(("Sell all (%d)"):format(#sellableShown))
		FitButton(v.sellAllButton, 120)
		v.sellAllButton:SetShown(vendor and true or false)
		v.sellAllButton:SetEnabled(#sellableShown > 0 and not Materialist.IsSelling())
	end

	local bar = shown > 0 or bank or ah or vendor
	v.mailBar:SetShown(bar and true or false)
	PlaceListBottom(bar and FOOT_BAR or FOOT)
end

----------------------------------------------------------------------------
-- Options view
--
-- Laid out afresh on every refresh, top to bottom from a list, so the lists
-- that grow (your other characters, your item overrides, recipe categories)
-- sit in their own sections, and the long ones fold away.
----------------------------------------------------------------------------
local altChecks = {}
local overrideRows = {}
local openCats = {} -- profession key -> its categories are unfolded, this session
local overridesOpen = false

local PLUS = "Interface\\Buttons\\UI-PlusButton-Up"
local MINUS = "Interface\\Buttons\\UI-MinusButton-Up"
local OVERRIDE_LABEL = { sell = "Always Sell", keep = "Always Keep", hide = "Hidden" }
local SCALES = { 0.8, 0.9, 1, 1.1, 1.25, 1.4 }

local function ContentWidth(v)
	local w = v.scroll:GetWidth()
	return (w and w > 0) and w or (PANEL_W - 60)
end

-- A line that folds a list away: a plus or minus sign, then its text.
local function NewFold(parent, onClick)
	local b = CreateFrame("Button", nil, parent)
	b:SetHeight(20)
	b.sign = b:CreateTexture(nil, "ARTWORK")
	b.sign:SetSize(14, 14)
	b.sign:SetPoint("LEFT", 4, 0)
	b.text = Text(b, "GameFontHighlightSmall")
	b.text:SetPoint("LEFT", b.sign, "RIGHT", 6, 0)
	b.text:SetJustifyH("LEFT")
	local hl = b:CreateTexture(nil, "HIGHLIGHT")
	hl:SetAllPoints()
	hl:SetColorTexture(1, 1, 1, 0.06)
	b:SetScript("OnClick", onClick)
	return b
end

local function SetFold(b, open, text, width)
	b.sign:SetTexture(open and MINUS or PLUS)
	b.text:SetText(text)
	b:SetWidth(width)
end

-- Your other characters, under the switch that counts them, each with a tick.
local function LayoutAlts(v, y)
	local alts = Materialist.GetAlts()
	for i, alt in ipairs(alts) do
		local cb = altChecks[i]
		if not cb then
			cb = CreateCheck(v.content, "", "Untick to stop counting what this character needs.")
			cb.setter = function(val)
				S().altsOff[cb.guid] = (not val) or nil
				Materialist:SettingsChanged()
			end
			altChecks[i] = cb
		end
		cb.guid = alt.guid
		cb:ClearAllPoints()
		cb:SetPoint("TOPLEFT", CARD_PAD + 22, y)
		local details = {}
		if alt.realm and alt.realm ~= "" then
			details[#details + 1] = alt.realm
		end
		details[#details + 1] = alt.faction or "?"
		details[#details + 1] = "updated " .. (alt.updated and date("%d %b", alt.updated) or "?")
		local name = alt.name or "?"
		if not alt.named then
			-- saved by an older Materialist; the mailbox needs the surname too
			details[#details + 1] = "log in on it once to save its surname"
		end
		SetCheckLabel(cb, ("%s |cff888888(%s)|r"):format(name, table.concat(details, ", ")))
		cb:SetChecked(not S().altsOff[alt.guid])
		cb:Show()
		y = y - 22
	end
	for i = #alts + 1, #altChecks do
		altChecks[i]:Hide()
	end
	v.altEmpty:ClearAllPoints()
	v.altEmpty:SetPoint("TOPLEFT", CARD_PAD + 30, y - 2)
	v.altEmpty:SetWidth(ContentWidth(v) - 2 * CARD_PAD - 34)
	v.altEmpty:SetShown(#alts == 0)
	if #alts == 0 then
		y = y - (v.altEmpty:GetStringHeight() + 8)
	end
	return y
end

-- Your item overrides, by name: what each is set to, and a button to undo it.
local function OverrideList()
	local list, missing = {}, false
	for itemID, value in pairs(MaterialistDB.overrides) do
		local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(itemID)
		if not name then
			missing = true
			if C_Item and C_Item.RequestLoadItemDataByID then
				C_Item.RequestLoadItemDataByID(itemID)
			end
		end
		list[#list + 1] = { itemID = itemID, value = value, name = name or ("Item " .. itemID) }
	end
	table.sort(list, function(a, b)
		return a.name < b.name
	end)
	return list, missing
end

local function GetOverrideRow(v, i)
	local r = overrideRows[i]
	if r then
		return r
	end
	r = CreateFrame("Frame", nil, v.content)
	r:SetHeight(20)
	r:EnableMouse(true)
	r.icon = r:CreateTexture(nil, "ARTWORK")
	r.icon:SetSize(16, 16)
	r.icon:SetPoint("LEFT", 0, 0)
	Skin.Icon(r.icon)
	r.remove = MakeButton(r, "Remove", 64)
	r.remove:SetHeight(18)
	r.remove:SetPoint("RIGHT", 0, 0)
	r.remove:SetScript("OnClick", function(self)
		Materialist.SetOverride(self.itemID, nil)
	end)
	r.kind = Text(r, "GameFontDisableSmall")
	r.kind:SetPoint("RIGHT", r.remove, "LEFT", -8, 0)
	r.name = Text(r, "GameFontHighlightSmall")
	r.name:SetPoint("LEFT", r.icon, "RIGHT", 6, 0)
	r.name:SetPoint("RIGHT", r.kind, "LEFT", -8, 0)
	r.name:SetJustifyH("LEFT")
	r.name:SetWordWrap(false)
	r:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetItemByID(self.itemID)
		GameTooltip:Show()
	end)
	r:SetScript("OnLeave", HideTooltip)
	overrideRows[i] = r
	return r
end

local waitingForNames = false

local function LayoutOverrides(v, y)
	local list, missing = OverrideList()
	local n = #list
	local open = overridesOpen and n > 0
	local fold = v.overridesFold
	fold:ClearAllPoints()
	fold:SetPoint("TOPLEFT", CARD_PAD, y)
	local foldWidth = ContentWidth(v) - 2 * CARD_PAD - 90
	if n == 0 then
		SetFold(fold, false, "Items you've set yourself: none yet. Right-click an item in the list to set one.", foldWidth)
	else
		SetFold(
			fold,
			open,
			("Items you've set yourself: %d  |cff888888(click to %s)|r"):format(n, open and "hide them" or "see them"),
			foldWidth
		)
	end
	fold.sign:SetShown(n > 0)
	fold:SetEnabled(n > 0)
	v.clearOverrides:ClearAllPoints()
	v.clearOverrides:SetPoint("RIGHT", v.content, "TOPRIGHT", -CARD_PAD, y - 10)
	v.clearOverrides:SetShown(n > 0)
	y = y - 24
	local shown = 0
	if open then
		for i, o in ipairs(list) do
			local r = GetOverrideRow(v, i)
			r.itemID, r.remove.itemID = o.itemID, o.itemID
			r.icon:SetTexture((C_Item and C_Item.GetItemIconByID and C_Item.GetItemIconByID(o.itemID)) or 134400)
			r.name:SetText(o.name)
			r.kind:SetText(OVERRIDE_LABEL[o.value] or tostring(o.value))
			r:ClearAllPoints()
			r:SetPoint("TOPLEFT", CARD_PAD + 26, y)
			r:SetWidth(ContentWidth(v) - 2 * CARD_PAD - 26)
			r:Show()
			y = y - 22
		end
		shown = n
	end
	for i = shown + 1, #overrideRows do
		overrideRows[i]:Hide()
	end
	-- Names the game hadn't loaded yet arrive in a moment.
	if open and missing and not waitingForNames then
		waitingForNames = true
		C_Timer.After(1, function()
			waitingForNames = false
			Materialist:RefreshListPanel()
		end)
	end
	return y
end

local function ConfirmClearOverrides()
	local n = 0
	for _ in pairs(MaterialistDB.overrides) do
		n = n + 1
	end
	if n == 0 then
		return
	end
	local function Clear()
		wipe(MaterialistDB.overrides)
		Materialist:SettingsChanged()
	end
	if not (StaticPopupDialogs and StaticPopup_Show) then
		Clear()
		return
	end
	StaticPopupDialogs.MATERIALIST_CLEAR_OVERRIDES = StaticPopupDialogs.MATERIALIST_CLEAR_OVERRIDES
		or {
			text = "%s",
			button1 = "Clear all",
			button2 = _G.CANCEL or "Cancel",
			OnAccept = Clear,
			timeout = 0,
			whileDead = true,
			hideOnEscape = true,
			preferredIndex = 3,
		}
	StaticPopup_Show(
		"MATERIALIST_CLEAR_OVERRIDES",
		("Forget what you've set for %d item%s?\n\nMaterialist goes back to deciding for them, and any you hid show in the list again."):format(
			n,
			n == 1 and "" or "s"
		)
	)
end

-- Untrained recipe categories, folded into one line per profession.
local function LayoutCategories(v, y)
	local profs = Materialist.Professions()
	local keys = {}
	for key, prof in pairs(profs) do
		if prof.recipes then
			keys[#keys + 1] = key
		end
	end
	table.sort(keys, function(a, b)
		return (profs[a].name or a) < (profs[b].name or b)
	end)

	local excluded = S().excludedCats
	local hi, ci = 0, 0
	for _, key in ipairs(keys) do
		local cats = Materialist.GetUntrainedCategories(key)
		if #cats > 0 then
			hi = hi + 1
			local h = catHeaders[hi]
			if not h then
				h = NewFold(v.content, function(self)
					openCats[self.key] = not openCats[self.key]
					RefreshOptions()
				end)
				catHeaders[hi] = h
			end
			h.key = key
			local off = 0
			for _, cat in ipairs(cats) do
				if excluded[cat.key] then
					off = off + 1
				end
			end
			SetFold(
				h,
				openCats[key],
				("%s  |cff888888%d categor%s, %s|r"):format(
					profs[key].name or key,
					#cats,
					#cats == 1 and "y" or "ies",
					off == 0 and "all counted" or (off .. " left out")
				),
				ContentWidth(v) - 2 * CARD_PAD
			)
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", CARD_PAD, y)
			h:Show()
			y = y - 22
			if openCats[key] then
				for _, cat in ipairs(cats) do
					ci = ci + 1
					local cb = catChecks[ci]
					if not cb then
						cb = CreateCheck(
							v.content,
							"",
							"Untick to stop keeping materials for these recipes."
						)
						cb.setter = function(val)
							S().excludedCats[cb.catKey] = (not val) or nil
							Materialist:SettingsChanged()
						end
						catChecks[ci] = cb
					end
					cb.catKey = cat.key
					cb:ClearAllPoints()
					cb:SetPoint("TOPLEFT", CARD_PAD + 22, y)
					SetCheckLabel(
						cb,
						("%s |cff888888(%d recipe%s)|r"):format(cat.name, cat.count, cat.count == 1 and "" or "s")
					)
					cb:SetChecked(not excluded[cat.key])
					cb:Show()
					y = y - 22
				end
			end
		end
	end
	for i = hi + 1, #catHeaders do
		catHeaders[i]:Hide()
	end
	for i = ci + 1, #catChecks do
		catChecks[i]:Hide()
	end
	v.catEmpty:ClearAllPoints()
	v.catEmpty:SetPoint("TOPLEFT", CARD_PAD + 4, y)
	v.catEmpty:SetShown(hi == 0)
	if hi == 0 then
		y = y - 20
	end
	return y
end

RefreshOptions = function()
	local v = optionsView
	for _, cb in ipairs(v.checks) do
		cb:SetChecked(cb.getter() and true or false)
	end
	for _, box in ipairs(v.numbers) do
		if not box:HasFocus() then
			box:SetText(tostring(S()[box.key]))
		end
	end
	for _, b in ipairs(v.namePicks) do
		local name = S()[b.key] or ""
		b:SetText(name ~= "" and name or "|cff999999None|r")
	end
	v.sourceButton:SetText(Materialist.AHSourceLabel(S().ahSource))
	v.skinButton:SetText(Skin.Label(S().skin))
	FitButton(v.skinButton, 150)
	v.reloadButton:SetShown(Skin.NeedsReload())
	v.scaleButton:SetText(("%d%%"):format(math.floor((S().scale or 1) * 100 + 0.5)))

	local width = ContentWidth(v)
	v.content:SetWidth(width)
	for _, note in ipairs(v.notes) do
		note:SetWidth(width - note.indent - CARD_PAD - 4)
	end
	for group, labels in pairs(v.columns) do
		local w = 0
		for _, fs in ipairs(labels) do
			w = math.max(w, fs:GetStringWidth() or 0)
		end
		v.colX[group] = math.floor(w + 18) -- labels start 4 in, then a gap
	end
	local y = 0
	for _, place in ipairs(v.layout) do
		y = place(y)
	end
	y = v.CloseCard(y)
	v.content:SetHeight(-y + 4)
end

local function SetAHSource(choice)
	S().ahSource = choice
	Materialist:SettingsChanged()
end

-- A menu of choices; without the game's menus, each click moves on to the
-- next choice instead.
local function ChoiceMenu(owner, title, choices, current, label, choose)
	if not (MenuUtil and MenuUtil.CreateContextMenu) then
		local at = 1
		for i, c in ipairs(choices) do
			if c == current then
				at = i
			end
		end
		choose(choices[at % #choices + 1])
		return
	end
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle(title)
		for _, c in ipairs(choices) do
			local text = label(c)
			if c == current then
				text = text .. "  (chosen)"
			end
			root:CreateButton(text, function()
				choose(c)
			end)
		end
	end)
end

local function OpenSourceMenu(owner)
	ChoiceMenu(owner, "Auction prices from", Materialist.AH_SOURCES, S().ahSource, Materialist.AHSourceLabel, SetAHSource)
end

local function OpenSkinMenu(owner)
	ChoiceMenu(owner, "Window skin", Skin.Offered(S().skin), S().skin, Skin.Label, Skin.Set)
end

local function ApplyWindowSize()
	if not panel then
		return
	end
	panel:SetScale(S().scale or 1)
	local size = S().size
	panel:SetSize(size and size[1] or PANEL_W, size and size[2] or PANEL_H)
end

local function OpenScaleMenu(owner)
	ChoiceMenu(owner, "Window size", SCALES, S().scale or 1, function(s)
		return ("%d%%"):format(math.floor(s * 100 + 0.5))
	end, function(s)
		S().scale = s
		ApplyWindowSize()
		RefreshOptions()
	end)
end

-- Back to the middle of the screen, at its first size.
function Materialist:ResetWindow()
	S().point, S().size, S().scale = nil, nil, 1
	if panel then
		ApplyWindowSize()
		panel:ClearAllPoints()
		panel:SetPoint("CENTER")
		Materialist:RefreshListPanel()
	end
end

-- Typing a name: for a character Materialist hasn't seen log in yet.
local function AskName(key, title)
	if not StaticPopup_Show then
		return
	end
	StaticPopupDialogs.MATERIALIST_TYPE_NAME = StaticPopupDialogs.MATERIALIST_TYPE_NAME
		or {
			text = "%s\n\nType the full name, first name and surname.",
			button1 = OKAY or "OK",
			button2 = CANCEL or "Cancel",
			hasEditBox = true,
			maxLetters = 48,
			OnShow = function(self, data)
				local box = self.GetEditBox and self:GetEditBox() or self.editBox or self.EditBox
				if box then
					box:SetText(S()[data] or "")
					box:HighlightText()
				end
			end,
			OnAccept = function(self, data)
				local box = self.GetEditBox and self:GetEditBox() or self.editBox or self.EditBox
				S()[data] = ((box and box:GetText()) or ""):match("^%s*(.-)%s*$")
				Materialist:RefreshListPanel()
			end,
			EditBoxOnEnterPressed = function(box, data)
				local dialog = box:GetParent()
				StaticPopupDialogs.MATERIALIST_TYPE_NAME.OnAccept(dialog, data)
				dialog:Hide()
			end,
			EditBoxOnEscapePressed = function(box)
				box:GetParent():Hide()
			end,
			timeout = 0,
			whileDead = true,
			hideOnEscape = true,
		}
	StaticPopup_Show("MATERIALIST_TYPE_NAME", title, nil, key)
end

-- Your characters this one can mail, then None, then typing a name.
function OpenNameMenu(owner)
	local key, current = owner.key, S()[owner.key] or ""
	local function Choose(name)
		return function()
			S()[key] = name
			Materialist:RefreshListPanel()
		end
	end
	local names = Materialist.MailableCharacters()
	if not (MenuUtil and MenuUtil.CreateContextMenu) then
		AskName(key, owner.title)
		return
	end
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle(owner.title)
		for _, name in ipairs(names) do
			root:CreateButton(name .. (name:lower() == current:lower() and "  (chosen)" or ""), Choose(name))
		end
		if #names == 0 then
			root:CreateTitle("Log in on your other characters once and they show up here.")
		end
		root:CreateButton("None" .. (current == "" and "  (chosen)" or ""), Choose(""))
		root:CreateButton("Type a name...", function()
			AskName(key, owner.title)
		end)
	end)
end

local function BuildOptionsView()
	local v = CreateFrame("Frame", nil, panel)
	local side, bottom = Skin.Margins()
	v:SetPoint("TOPLEFT", side, -58)
	v:SetPoint("BOTTOMRIGHT", -side, bottom)
	v:Hide()
	optionsView = v

	-- The cards fill the page; Modern's thin scroll bar sits in the window's
	-- margin beside them, so they line up with the other tabs' cards.
	local scroll = CreateFrame("ScrollFrame", "MaterialistOptionsScroll", v, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT")
	scroll:SetPoint("BOTTOMRIGHT", -Skin.BarRoom(), 0)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(PANEL_W - 60, 1)
	scroll:SetScrollChild(content)
	v.scroll, v.content = scroll, content
	v.checks, v.numbers, v.namePicks, v.notes, v.layout = {}, {}, {}, {}, {}
	v.columns, v.colX = {}, {}
	Skin.ScrollFrame(scroll, true)

	-- Each entry places its part of the page at y and returns where the next starts.
	local function Add(place)
		v.layout[#v.layout + 1] = place
	end
	local function Place(region, x, height)
		Add(function(y)
			region:ClearAllPoints()
			region:SetPoint("TOPLEFT", CARD_PAD + x, y)
			return y - height
		end)
	end

	-- Each part of the page is a card: a title, a line under it, then its
	-- settings. A card ends where the next one starts.
	local function CloseCard(y)
		local card = v.openCard
		if card then
			y = y - 6
			card:SetPoint("BOTTOMRIGHT", content, "TOPRIGHT", 0, y)
			v.openCard = nil
		end
		return y
	end
	v.CloseCard = CloseCard
	local first = true
	local function Header(text)
		local card = NewCard(content, text)
		local isFirst = first
		first = false
		Add(function(y)
			y = CloseCard(y)
			if not isFirst then
				y = y - CARD_GAP
			end
			card:ClearAllPoints()
			card:SetPoint("TOPLEFT", content, "TOPLEFT", 0, y)
			v.openCard = card
			return y - CARD_HEAD
		end)
	end
	-- A small line of text of its own, such as the one above a row of ticks.
	local function Label(text, indent)
		local fs = Text(content, "GameFontHighlightSmall")
		fs:SetText(text)
		Add(function(y)
			fs:ClearAllPoints()
			fs:SetPoint("TOPLEFT", CARD_PAD + (indent or 0) + 4, y - 3)
			return y - 18
		end)
	end
	local function Note(text, indent)
		local fs = Text(content, "GameFontDisableSmall")
		fs:SetJustifyH("LEFT")
		fs:SetText(text)
		fs.indent = CARD_PAD + (indent or 4)
		v.notes[#v.notes + 1] = fs
		Add(function(y)
			fs:ClearAllPoints()
			fs:SetPoint("TOPLEFT", fs.indent, y - 2)
			return y - (fs:GetStringHeight() + 8)
		end)
	end
	local function Check(label, tip, getter, setter)
		local cb = CreateCheck(content, label, tip)
		cb.getter, cb.setter = getter, setter
		v.checks[#v.checks + 1] = cb
		return cb
	end
	local function SettingCheck(key, label, tip)
		return Check(label, tip, function()
			return S()[key]
		end, function(val)
			S()[key] = val
			Materialist:SettingsChanged()
		end)
	end
	local function Toggle(key, label, tip, indent)
		local cb = SettingCheck(key, label, tip)
		Place(cb, indent or 0, 24)
		return cb
	end
	-- Labels in a group share a column: the boxes, buttons or ticks beside
	-- them all start just right of the longest one (see RefreshOptions).
	local function Join(group, fs)
		v.columns[group] = v.columns[group] or {}
		table.insert(v.columns[group], fs)
	end
	-- Several ticks on one line, after an optional label.
	local function Row(label, checks, indent, group)
		local x = indent or 0
		local fs
		if label then
			fs = Text(content, "GameFontHighlightSmall")
			fs:SetText(label)
			if group then
				Join(group, fs)
			end
		end
		for i, cb in ipairs(checks) do
			if i > 1 then
				cb:SetPoint("LEFT", checks[i - 1].label, "RIGHT", 12, 0)
			elseif fs and not group then
				cb:SetPoint("LEFT", fs, "RIGHT", 8, 0)
			end
		end
		Add(function(y)
			if fs then
				fs:ClearAllPoints()
				fs:SetPoint("TOPLEFT", CARD_PAD + x + 4, y - 5)
			end
			if group then
				-- the tick's box sits 4 in from the button's edge
				checks[1]:ClearAllPoints()
				checks[1]:SetPoint("TOPLEFT", CARD_PAD + v.colX[group] - 4, y)
			elseif not fs then
				checks[1]:ClearAllPoints()
				checks[1]:SetPoint("TOPLEFT", CARD_PAD + x, y)
			end
			return y - 24
		end)
	end
	local function NumberBox(key, minimum)
		local box = CreateFrame("EditBox", nil, content, "InputBoxTemplate")
		box:SetSize(44, 20)
		box:SetAutoFocus(false)
		Skin.EditBox(box, true)
		box:SetNumeric(true)
		box:SetMaxLetters(4)
		box.key = key
		box:SetScript("OnEnterPressed", function(self)
			self:ClearFocus()
		end)
		box:SetScript("OnEscapePressed", function(self)
			self:SetText(tostring(S()[key]))
			self:ClearFocus()
		end)
		box:SetScript("OnEditFocusLost", function(self)
			local n = tonumber(self:GetText())
			if n and n >= minimum and n ~= S()[key] then
				S()[key] = n
				Materialist:SettingsChanged()
			end
			self:SetText(tostring(S()[key]))
		end)
		v.numbers[#v.numbers + 1] = box
		return box
	end
	-- A label, then something beside it (a box or a button), on its own line.
	-- In a group, the box or button starts at the group's column; without
	-- one, it follows its label.
	local function Labelled(label, widget, indent, tip, group)
		local fs = Text(content, "GameFontHighlightSmall")
		fs:SetText(label)
		if group then
			Join(group, fs)
		else
			widget:SetPoint("LEFT", fs, "RIGHT", 10, 0)
		end
		if tip then
			widget:HookScript("OnEnter", function(self)
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				GameTooltip:SetText(label, 1, 1, 1)
				GameTooltip:AddLine(tip, 0.9, 0.9, 0.9, true)
				GameTooltip:Show()
			end)
			widget:HookScript("OnLeave", HideTooltip)
		end
		Add(function(y)
			fs:ClearAllPoints()
			fs:SetPoint("TOPLEFT", CARD_PAD + (indent or 0) + 4, y - 5)
			if group then
				widget:ClearAllPoints()
				widget:SetPoint("LEFT", content, "TOPLEFT", CARD_PAD + v.colX[group], y - 10)
			end
			return y - 28
		end)
		return fs
	end
	-- A character's name, picked from a menu of your own characters (or
	-- typed, for one Materialist hasn't seen yet).
	local function NamePick(key, label, tip, group)
		local b = MakeButton(content, "", 170)
		b.key, b.title = key, label
		b:SetScript("OnClick", OpenNameMenu)
		v.namePicks[#v.namePicks + 1] = b
		Labelled(label, b, 0, tip, group)
		return b
	end

	-- Window -------------------------------------------------------------
	Header("Window")
	local opens = {}
	for _, def in ipairs({
		{ "autoOpenAH", "Auction house" },
		{ "autoOpenMerchant", "Vendor" },
		{ "autoOpenMail", "Mailbox" },
		{ "autoOpenBank", "Bank" },
	}) do
		opens[#opens + 1] = SettingCheck(def[1], def[2], "The window opens when you get there.")
	end
	Label("Open by itself at")
	Row(nil, opens)
	Toggle(
		"autoOpenWhenUseful",
		"Only when there's something to do there",
		"At the auction house: something you could sell there. At a vendor: something with a Sell button. At the mailbox: something to mail to one of your characters. At the bank: Keep materials to put away, or something in the bank to take out and use, sell or mail."
	)
	Toggle(
		"closeOnLeave",
		"Close it when I leave, even if I opened it myself",
		"When you walk away from the auction house, a vendor, the mailbox or the bank, the window closes too. With this off, it only closes if it opened by itself."
	)
	local scale = MakeButton(content, "", 70)
	scale:SetScript("OnClick", OpenScaleMenu)
	v.scaleButton = scale
	Labelled(
		"Size",
		scale,
		0,
		"Makes everything in the window bigger or smaller. To make it taller or wider instead, drag its bottom-right corner.",
		"window"
	)
	local reset = MakeButton(content, "Reset position and size", 170)
	reset:SetPoint("LEFT", scale, "RIGHT", 8, 0)
	reset:SetScript("OnClick", function()
		Materialist:ResetWindow()
	end)
	v.resetButton = reset
	local skin = MakeButton(content, "", 150)
	skin:SetScript("OnClick", OpenSkinMenu)
	v.skinButton = skin
	Labelled(
		"Skin",
		skin,
		0,
		"Modern is flat and dark. WoW Forever matches the game's own windows, and Classic looks like the old vanilla dialog boxes. If you use EllesmereUI or ElvUI, the window can match that instead (EllesmereUI needs its Blizzard Skins+ module for this; without it you get Modern in EllesmereUI's colours). Automatic picks whichever fits your UI. A new skin shows after a reload.",
		"window"
	)
	local reload = MakeButton(content, "Reload to apply", 120)
	reload:SetPoint("LEFT", skin, "RIGHT", 6, 0)
	reload:SetScript("OnClick", function()
		ReloadUI()
	end)
	v.reloadButton = reload

	-- Bag marks ----------------------------------------------------------
	Header("Bags and tooltips")
	Toggle(
		"enabled",
		"Show icons on items in my bags",
		"A small round icon in the corner of each slot: a coin for things to sell, a pocket watch for things to keep, a letter for things to mail, and so on. It works with almost every bag addon."
	)
	Toggle(
		"markNeeded",
		"Use the profession's icon for items I still need",
		"Items that still give you skill-ups, and tools like enchanting rods, show the icon of the profession that uses them. Corner icons only, not borders."
	)
	Toggle(
		"markQuestItems",
		"Mark quest items I'm done with",
		"A red X means you've finished every quest the item is known to be for. A yellow ? means it isn't for any quest you have now: it may be left from a quest you dropped, or for one you haven't started. Point at the item to see which, and check before you delete one."
	)
	Toggle(
		"borderMarks",
		"Use coloured borders instead of corner icons",
		"Borders are easier to spot, but they cover the quality colour your bag addon may show. Pink means sell and teal means keep. To change the colours, type /mats color or /mats keepcolor."
	)
	Toggle("tooltipHint", "Add a line to item tooltips", "Says whether to sell, keep or use the item, and which recipes it's for.")
	Toggle(
		"tooltipQuests",
		"Show which quests an item is for",
		"Adds the quest's name and number, and whether it's in your log, finished or not started yet. For cloth, ore and other things lots of quests ask for, it shows only the quests in your log."
	)
	Toggle(
		"tooltipCounts",
		"Show how many my other characters have",
		"Counts what's in each of your other characters' bags, and their bank as of their last visit. A character shows up once you've logged in on it with this version."
	)

	-- What counts --------------------------------------------------------
	Header("What to keep")
	Toggle(
		"includeUntrained",
		"Keep materials for recipes I haven't learned yet",
		"Untick to go only by the recipes you know. To leave out just some kinds of recipe, use the last part of this page."
	)
	local horizon = NumberBox("keepHorizon", 0)
	Labelled(
		"Plan ahead by",
		horizon,
		22,
		"A recipe keeps its materials only if it goes grey within this many skill points of where you are now. 0 means no limit."
	)
	local points = Text(content, "GameFontDisableSmall")
	points:SetPoint("LEFT", horizon, "RIGHT", 6, 0)
	points:SetText("skill points (0 = no limit)")
	Toggle(
		"includeSoD",
		"Also keep materials for Season of Discovery recipes",
		"The game lists some recipes under Season of Discovery. It's not clear WoW Forever lets you learn them, so they don't count unless you tick this. Any you've already learned always count."
	)
	Toggle(
		"ignoreNonMaterials",
		"Ignore potions, gear and other non-materials",
		"Some recipes use potions or other consumables. With this on, those items are left alone, since you probably want to use them. Raw fish and meat still count for Cooking."
	)
	Toggle(
		"flagUnused",
		"Point out trade goods none of my professions use",
		"They show as Unused, once every crafting profession you have is scanned."
	)
	local maxed = SettingCheck(
		"disableAtMax",
		"Ignore a profession once its skill reaches",
		"Once you're at max skill every recipe is grey, so all its materials would show as Sell. A tier cap like 75/75 doesn't count, since you'd just train the next rank."
	)
	Place(maxed, 0, 24)
	local maxBox = NumberBox("maxSkill", 1)
	maxBox:SetPoint("LEFT", maxed.label, "RIGHT", 8, 0)
	v.overridesFold = NewFold(content, function()
		overridesOpen = not overridesOpen
		RefreshOptions()
	end)
	v.clearOverrides = MakeButton(content, "Clear all", 80)
	v.clearOverrides:SetScript("OnClick", ConfirmClearOverrides)
	Add(function(y)
		return LayoutOverrides(v, y - 4)
	end)

	-- Characters ---------------------------------------------------------
	Header("Your bank and other characters")
	Toggle(
		"includeBank",
		"Include my bank in the list",
		"Shows what's in your bank alongside your bags. Materialist remembers your bank from your last visit, so it shows even when you're not there."
	)
	Toggle(
		"useAlts",
		"Count my other characters' professions",
		"If this character doesn't need an item but another of yours does, it shows as Mail instead of Sell. Each character needs to log in and scan once. Only characters you can mail count: the same faction, on the same or a connected realm."
	)
	v.altEmpty = Text(content, "GameFontDisableSmall")
	v.altEmpty:SetJustifyH("LEFT")
	v.altEmpty:SetText("None yet. Log in on another character and scan its professions, and it'll show up here.")
	Add(function(y)
		return LayoutAlts(v, y)
	end)
	NamePick(
		"bankAlt",
		"Bank alt",
		"A character to send your materials to. At the mailbox you get a button that mails them. Click to pick one of your characters.",
		"mail"
	)
	local sends = {}
	for _, def in ipairs({ { "keep", "Keep" }, { "safe", "Sell" }, { "unused", "Unused" } }) do
		local key = def[1]
		sends[#sends + 1] = Check(
			def[2],
			"Send " .. def[2] .. " items to your bank alt. Anything another of your characters wants goes to them instead.",
			function()
				return S().bankAltSends[key]
			end,
			function(val)
				S().bankAltSends[key] = val
				Materialist:RefreshListPanel()
			end
		)
	end
	Row("Send it", sends, 0, "mail")
	NamePick(
		"gearTo",
		"Send unbound gear to",
		"Weapons and armour, green or better, that aren't soulbound yet, like Bind on Equip gear for your enchanter to disenchant. It gets its own button at the mailbox. Click to pick one of your characters.",
		"mail"
	)
	Note(
		"At the mailbox, a Mail button fills in the name and attaches the items, and you press Send. At the bank, Put in bank and Take from bank move a whole group at once, such as everything marked Keep."
	)

	-- Selling ------------------------------------------------------------
	Header("Selling")
	Toggle(
		"markVendor",
		"Point out items a vendor pays more for than the auction house",
		"Compares the vendor price with the auction house price after its 5% cut. It covers anything you could sell, not just materials, but never things you're keeping. These get a small bag icon."
	)
	Toggle(
		"vendorGuard",
		"Don't sell what the auction house pays more for",
		"At a vendor, items worth more on the auction house (after its 5% cut) get a grey AH instead of a Sell button, and Sell all skips them. Hover the AH to see both prices. Items with no auction price yet can still be sold, so check prices at the auction house first."
	)
	local source = MakeButton(content, "", 190)
	source:SetScript("OnClick", OpenSourceMenu)
	v.sourceButton = source
	Labelled(
		"Auction prices from",
		source,
		0,
		"Newest available uses the most recent price it has: from Materialist's own check, or from AuctionMaster or Auctionator if you use them. At the auction house, the Check AH prices button looks up each item you could sell, about one a second. Your own searches there count too."
	)

	-- Containers ---------------------------------------------------------
	Header("Opening containers")
	Toggle(
		"autoOpenContainers",
		"Open clams and other containers when they reach my bags",
		"Anything that says <Right Click to Open>: clams, pouches, satchels, or a lockbox once it's picked. Gift-wrapped items stay shut. It opens one at a time, and waits while you're in combat, casting, looting, or at a vendor, mailbox, bank, auction house or trade window. If EllesmereUI's Auto Open Containers is on, Materialist leaves it to that."
	)

	-- Categories ---------------------------------------------------------
	Header("Recipes you haven't learned")
	Note("Click a profession to choose which kinds of recipe count. You might leave out Camping, say, if you'll never make those.")
	v.catEmpty = Text(content, "GameFontDisableSmall")
	v.catEmpty:SetText("Scan a profession and its recipe categories show up here.")
	Add(function(y)
		return LayoutCategories(v, y)
	end)
end

----------------------------------------------------------------------------
-- Window
----------------------------------------------------------------------------
local function RefreshCurrent()
	if not (panel and panel:IsShown()) then
		return
	end
	local n = Unscanned()
	panel.profsTab:SetText(n > 0 and ("Professions |cffff6060(%d)|r"):format(n) or "Professions")
	if panel.view == "options" then
		RefreshOptions()
	elseif panel.view == "professions" then
		RefreshProfessions()
	else
		RefreshItems()
	end
end

local function ShowView(name)
	panel.view = name
	if name ~= "professions" then
		HideCastOverlay()
	end
	itemsView:SetShown(name == "items")
	profsView:SetShown(name == "professions")
	optionsView:SetShown(name == "options")
	Skin.SelectTab(panel.itemsTab, name == "items")
	Skin.SelectTab(panel.profsTab, name == "professions")
	Skin.SelectTab(panel.optionsTab, name == "options")
	RefreshCurrent()
end

local function BuildPanel()
	if panel then
		return
	end
	Skin.Start()
	panel = CreateFrame("Frame", "MaterialistFrame", UIParent, "BasicFrameTemplateWithInset")
	ApplyWindowSize()
	Skin.Window(panel, "Materialist")
	local p = S().point
	if p then
		panel:SetPoint(p[1], UIParent, p[2], p[3], p[4])
	else
		panel:SetPoint("CENTER")
	end
	panel:SetFrameStrata("HIGH")
	panel:SetToplevel(true) -- comes to the front when clicked
	panel:SetClampedToScreen(true)
	panel:SetMovable(true)
	panel:EnableMouse(true)
	panel:RegisterForDrag("LeftButton")
	local function SavePlace(self)
		self:StopMovingOrSizing()
		local point, _, relPoint, x, y = self:GetPoint()
		S().point = { point, relPoint, x, y }
	end
	panel:SetScript("OnDragStart", panel.StartMoving)
	panel:SetScript("OnDragStop", SavePlace)

	-- Drag the bottom-right corner for a taller or wider window. The size
	-- follows the mouse from where the drag started, worked out here rather
	-- than by the game's StartSizing: on WoW Forever that can make a window
	-- jump on a plain click. The top-left corner stays put, and the window
	-- can't grow past the right or bottom edge of the screen.
	local grip = CreateFrame("Button", nil, panel)
	grip:SetSize(16, 16)
	grip:SetPoint("BOTTOMRIGHT", -3, 3)
	grip:SetFrameLevel(panel:GetFrameLevel() + 20)
	grip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
	grip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
	grip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
	local function Cursor()
		local x, y = GetCursorPosition()
		local scale = panel:GetEffectiveScale() or 1
		return x / scale, y / scale
	end
	local function StopSizing()
		if grip:GetScript("OnUpdate") then
			grip:SetScript("OnUpdate", nil)
			SavePlace(panel)
			S().size = { math.floor(panel:GetWidth() + 0.5), math.floor(panel:GetHeight() + 0.5) }
		end
	end
	grip:SetScript("OnMouseDown", function(_, button)
		if button ~= "LeftButton" then
			return
		end
		local left, top = panel:GetLeft(), panel:GetTop()
		if not (left and top) then
			return
		end
		panel:ClearAllPoints()
		panel:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", left, top)
		local x0, y0 = Cursor()
		local w0, h0 = panel:GetWidth(), panel:GetHeight()
		-- the screen's width in the window's own scale
		local screen = (UIParent:GetEffectiveScale() or 1) / (panel:GetEffectiveScale() or 1)
		local maxW = math.max(PANEL_W, UIParent:GetWidth() * screen - left)
		local maxH = math.max(MIN_H, top)
		grip:SetScript("OnUpdate", function()
			if not IsMouseButtonDown("LeftButton") then
				StopSizing()
				return
			end
			local x, y = Cursor()
			local w = math.floor(math.min(maxW, math.max(PANEL_W, w0 + x - x0)) + 0.5)
			local h = math.floor(math.min(maxH, math.max(MIN_H, h0 + y0 - y)) + 0.5)
			if w ~= math.floor(panel:GetWidth() + 0.5) or h ~= math.floor(panel:GetHeight() + 0.5) then
				panel:SetSize(w, h)
			end
		end)
	end)
	grip:SetScript("OnMouseUp", StopSizing)
	panel.grip = grip
	panel:SetScript("OnSizeChanged", function()
		Materialist:RefreshListPanel()
	end)
	panel.TitleText:SetText("Materialist")
	panel:Hide()
	tinsert(UISpecialFrames, "MaterialistFrame")

	panel.itemsTab = MakeTab(panel, "Items", 90)
	panel.itemsTab:SetPoint("TOPLEFT", (Skin.Margins()), -30)
	panel.itemsTab:SetScript("OnClick", function()
		ShowView("items")
	end)
	panel.profsTab = MakeTab(panel, "Professions", 120)
	panel.profsTab:SetPoint("LEFT", panel.itemsTab, "RIGHT", 4, 0)
	panel.profsTab:SetScript("OnClick", function()
		ShowView("professions")
	end)
	panel.optionsTab = MakeTab(panel, "Options", 90)
	panel.optionsTab:SetPoint("LEFT", panel.profsTab, "RIGHT", 4, 0)
	panel.optionsTab:SetScript("OnClick", function()
		ShowView("options")
	end)

	BuildItemsView()
	BuildProfessionsView()
	BuildOptionsView()

	panel:SetScript("OnShow", function(self)
		ShowView(self.view or "items")
	end)
	panel:SetScript("OnHide", function()
		autoOpened = false
		HideCastOverlay()
	end)
end

function Materialist:RefreshListPanel()
	if refreshQueued or not (panel and panel:IsShown()) then
		return
	end
	refreshQueued = true
	C_Timer.After(0, function()
		refreshQueued = false
		RefreshCurrent()
	end)
end

function Materialist:ShowPanel(view)
	BuildPanel()
	-- Until something is scanned the list is empty, so start where the
	-- scanning is.
	if view == nil or view == "items" then
		local _, any, total = Unscanned()
		if total > 0 and not any then
			view = "professions"
		end
	end
	panel.view = view or panel.view or "items"
	if panel:IsShown() then
		ShowView(panel.view)
	else
		panel:Show()
	end
end

function Materialist:ToggleListPanel(view)
	BuildPanel()
	if panel:IsShown() and (not view or panel.view == view) then
		panel:Hide()
	else
		Materialist:ShowPanel(view)
	end
end

-- Visiting the AH, a vendor, a mailbox or the bank opens the window (open is
-- false when that place's option is off). Leaving closes it again if it
-- opened itself, or however it was opened with closeOnLeave on. A leave with
-- no visit before it (a second close event, say) closes nothing.
local visiting = false

-- Whether the window has anything to do at a place, for "only when
-- there's something to do there": at the auction house, something you could
-- list (not soulbound, and not worth more to a vendor); at a vendor,
-- something with a Sell button; at the mailbox, something to mail. At the
-- bank: Keep materials in your bags to put away, or, in the bank as it was
-- last seen, anything else Materialist has a verdict on, to take out and
-- use, sell or mail.
local function HasWork(place)
	if place == "mail" then
		return #Materialist.MailTargets() > 0
	end
	local function Useful(itemID, link, bound, inBank)
		if Materialist.IsHidden(itemID) then
			return false
		end
		local status = Materialist.GetItemStatus(itemID)
		local vendor = Materialist.VendorVerdict(itemID, link, status) ~= nil
		if place == "ah" then
			return (status == "safe" or status == "unused") and not bound and not vendor
		elseif place == "merchant" then
			status = vendor and "vendor" or status
			return SELLABLE[status] and SellPrice(itemID) > 0 and not Materialist.SellBlocked(itemID, link)
		elseif place == "bank" then
			if inBank then
				return status ~= nil and status ~= "keep"
			end
			return status == "keep"
		end
		return true
	end
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID and Useful(info.itemID, info.hyperlink, info.isBound) then
				return true
			end
		end
	end
	local bank = place == "bank" and MaterialistCharDB.bank
	if bank then
		for itemID, rec in pairs(bank.items) do
			if Useful(itemID, rec.l, false, true) then
				return true
			end
		end
	end
	return false
end

function Materialist:AutoOpenPanel(open, place)
	visiting = true
	if open == false then
		return
	end
	if place and S().autoOpenWhenUseful and not HasWork(place) then
		return
	end
	BuildPanel()
	if panel:IsShown() then
		return
	end
	Materialist:ShowPanel("items")
	autoOpened = true
end

function Materialist:AutoClosePanel()
	local wasVisiting = visiting
	visiting = false
	if panel and panel:IsShown() and (autoOpened or (wasVisiting and S().closeOnLeave)) then
		panel:Hide()
	end
end

function Materialist_OnAddonCompartmentClick()
	Materialist:ToggleListPanel("items")
end

function Materialist_OnAddonCompartmentEnter(_, owner)
	GameTooltip:SetOwner(owner, "ANCHOR_LEFT")
	GameTooltip:SetText("Materialist")
	GameTooltip:AddLine("Which materials to sell, keep, or still need for skill-ups.", 1, 1, 1, true)
	GameTooltip:Show()
end

function Materialist_OnAddonCompartmentLeave()
	GameTooltip:Hide()
end
