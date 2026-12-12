-- The Materialist window. Items: what's in your bags with a Sell / Vendor /
-- Keep / Needed / Unused verdict; drag or click a row to pick the item up so it can
-- go straight onto the auction house, a mailbox or a vendor. Options: every
-- setting, plus per-category control over which untrained recipes count.
-- Reads bags directly, so no bag or tooltip addon can get in its way.

local PANEL_W, PANEL_H = 460, 540
local ROW_H = 22
local PROF_H = 20
-- At a vendor every row keeps room for a Sell button on the right, so the
-- columns stay lined up whether or not a row has one.
local SELL_W, SELL_H = 38, 18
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
		"Your recipes use these, but none can give a skill-up any more. Also shows Vendor items: ones that sell for more at a vendor than on the auction house.",
	},
	{ "unused", "Unused", "Trade goods none of your professions use. Needs every profession scanned." },
	{ "alt", "Mail", "Not needed on this character, but another of yours on this realm needs or keeps it." },
	{ "keep", "Keep", "Nothing you know needs these today, but a recipe you haven't trained does." },
	{ "needed", "Needed", "A recipe you know still gives skill-ups from these." },
	{ "quest", "Quest", "Quest items you're done with (the quest they start is complete), or that none of your current quests mention." },
}
-- Both quest verdicts share one filter; Vendor items show with Sell.
local FILTER_KEY = { questdone = "quest", questold = "quest", vendor = "safe" }
local OVERRIDES = {
	{ "sell", "Always Sell" },
	{ "keep", "Always Keep" },
	{ "hide", "Hide from this list" },
}

local panel, itemsView, optionsView
local rows, profLines, catHeaders, catChecks = {}, {}, {}, {}
local searchText = ""
local visibleIDs = {} -- item IDs the list is showing, for "Everything the list shows"
local sellableShown = {} -- item IDs of shown rows with a Sell button, for Sell all
local autoOpened = false
local refreshQueued = false

local RefreshItems, RefreshOptions, RefreshMailBar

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
	line = CreateFrame("Frame", nil, itemsView.profBox)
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
		print("|cff33ff99Materialist|r: professions can't be opened during combat -- try again after, or open it from your spellbook.")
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
		line.text:SetText(known and "No crafting professions learned yet." or "Couldn't read your professions.")
		line.state:SetText("")
		line.open:Hide()
		line:Show()
		shown = 1
	end
	for i = shown + 1, #profLines do
		profLines[i]:Hide()
	end
	itemsView.profBox:SetHeight(shown * PROF_H)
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
					label = label .. " (current)"
				end
				root:CreateButton(label, Choose(choice[1]))
			end
			if current then
				root:CreateButton("Clear my override", Choose(nil))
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
	GameTooltip:AddLine("So it has no Sell button here, and Sell all leaves it.", 0.9, 0.9, 0.9, true)
	GameTooltip:AddLine("To sell it here anyway, untick \"Don't vendor what the AH pays more for\" in Options.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

local function SellButtonTooltip(self)
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	local _, count, copper = Materialist.SellStacks(self.row.itemID)
	GameTooltip:SetText(("Sell %d to the vendor"):format(count), 1, 1, 1)
	GameTooltip:AddLine(
		("For %s. Only what's in your bags; any in the bank stay there."):format(Materialist.CoinText(copper)),
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine("Changed your mind? The vendor's Buyback tab has your recent sales.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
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
	return "Click Scan next to a profession above to get started."
end

RefreshItems = function()
	local f = S().filters
	for _, cb in ipairs(itemsView.filters) do
		cb:SetChecked(cb.getter() and true or false)
	end
	local visible, value = {}, 0
	local items, bankSeen = CollectItems()
	for _, it in ipairs(items) do
		it.name = ItemName(it)
		local show = f[FILTER_KEY[it.status] or it.status] and (f.hidden or not it.hidden)
		if show and searchText ~= "" then
			show = it.name:lower():find(searchText, 1, true) ~= nil
		end
		if show then
			visible[#visible + 1] = it
			if (it.status == "safe" or it.status == "unused" or it.status == "vendor") and not it.hidden then
				value = value + SellPrice(it.itemID) * (it.count + it.bank)
			end
		end
	end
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
	local statusRight = atVendor and -(SELL_W + 6) or -4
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
	if #visible == 0 then
		local row = GetRow(1)
		row.itemID, row.bag, row.slot, row.link = nil, nil, nil, nil
		row.sell:Hide()
		row.ahTag:Hide()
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
		"Vendor value of Sell, Vendor + Unused: " .. (value > 0 and CoinText(value) or "|cff999999none|r")
	)
	RefreshMailBar()
end

local function BuildItemsView()
	local v = CreateFrame("Frame", nil, panel)
	local side, bottom = Skin.Margins()
	v:SetPoint("TOPLEFT", side, -58)
	v:SetPoint("BOTTOMRIGHT", -side, bottom)
	itemsView = v

	v.profBox = CreateFrame("Frame", nil, v)
	v.profBox:SetPoint("TOPLEFT")
	v.profBox:SetPoint("TOPRIGHT")
	v.profBox:SetHeight(PROF_H)

	local search = CreateFrame("EditBox", nil, v, "SearchBoxTemplate")
	search:SetSize(160, 20)
	search:SetPoint("TOPLEFT", v.profBox, "BOTTOMLEFT", 8, -8)
	search:SetAutoFocus(false)
	Skin.EditBox(search)
	search:HookScript("OnTextChanged", function(self)
		searchText = (self:GetText() or ""):lower()
		RefreshItems()
	end)
	v.search = search

	v.countText = Text(v, "GameFontDisableSmall")
	v.countText:SetPoint("LEFT", search, "RIGHT", 12, 0)

	v.filters = {}
	local prev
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
		if prev then
			cb:SetPoint("LEFT", prev.label, "RIGHT", 10, 0)
		else
			cb:SetPoint("TOPLEFT", search, "BOTTOMLEFT", -8, -4)
		end
		v.filters[#v.filters + 1] = cb
		prev = cb
	end

	local scroll = CreateFrame("ScrollFrame", "MaterialistItemsScroll", v, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT", v.filters[1], "BOTTOMLEFT", 0, -4)
	scroll:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", -24, 36)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(PANEL_W - 60, ROW_H)
	scroll:SetScrollChild(content)
	v.scroll, v.content = scroll, content
	Skin.ScrollFrame(scroll)

	v.value = Text(v, "GameFontHighlightSmall")
	v.value:SetPoint("BOTTOMLEFT", 2, 18)
	v.hint = Text(v, "GameFontDisableSmall")
	v.hint:SetPoint("BOTTOMLEFT", 2, 4)
	v.hint:SetText("Drag or click to pick up. Shift-click to link. Right-click for options.")

	-- At the mailbox: one button per character you have items for. At the
	-- bank: Put in bank / Take from bank.
	v.mailBar = CreateFrame("Frame", nil, v)
	v.mailBar:SetPoint("BOTTOMLEFT", 0, 34)
	v.mailBar:SetPoint("BOTTOMRIGHT", -2, 34)
	v.mailBar:SetHeight(24)
	v.mailBar:Hide()
	v.mailButtons = {}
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
	GameTooltip:AddLine("Click to fill in the recipient and attach these (12 at most), then press Send.", 0.9, 0.9, 0.9, true)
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
	put = { "Put in bank", "Pick a verdict, e.g. Keep: every stack of it in your bags goes into the bank." },
	take = { "Take from bank", "Pick a verdict, e.g. Sell: every stack of it in the bank comes out into your bags." },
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
		"Searches the auction house for each item in your bags you could sell, about one a second, and flags the ones that sell for more at a vendor. Click again to stop.",
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine("Items you're keeping, and ones checked in the last 10 minutes, are skipped.", 0.7, 0.7, 0.7, true)
	GameTooltip:Show()
end

local function SellAllTooltip(self)
	local stacks, copper = Materialist.SellAllSummary(sellableShown)
	GameTooltip:SetOwner(self, "ANCHOR_TOP")
	GameTooltip:SetText("Sell all", 1, 1, 1)
	GameTooltip:AddLine(
		("Sells every item in the list with a Sell button: %s from your bags, for %s."):format(Plural(stacks, "stack"), CoinText(copper)),
		0.9,
		0.9,
		0.9,
		true
	)
	GameTooltip:AddLine(
		"Follows the list's filters and search, so untick Unused, say, to keep those. Items worth more on the AH are left. Over 12 stacks it asks first: the vendor's Buyback tab only keeps your last 12.",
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
	v.scroll:SetPoint("BOTTOMRIGHT", v, "BOTTOMRIGHT", -24, bar and 62 or 36)
end

----------------------------------------------------------------------------
-- Options view
----------------------------------------------------------------------------
-- Your other characters, each with a tick to count it or not.
local altHeader, altEmpty
local altChecks = {}

local function RefreshAltList(v, y)
	if not altHeader then
		altHeader = Text(v.content, "GameFontNormal")
		altHeader:SetText("Your other characters")
		altEmpty = Text(v.content, "GameFontDisableSmall")
		altEmpty:SetWidth(PANEL_W - 80)
		altEmpty:SetJustifyH("LEFT")
		altEmpty:SetText("None yet. Log in on another character and scan its professions; it'll show up here.")
	end
	altHeader:ClearAllPoints()
	altHeader:SetPoint("TOPLEFT", 2, y)
	y = y - 22
	local alts = Materialist.GetAlts()
	for i, alt in ipairs(alts) do
		local cb = altChecks[i]
		if not cb then
			cb = CreateCheck(v.content, "", "Unticked: this character's needs are ignored here.")
			cb.setter = function(val)
				S().altsOff[cb.guid] = (not val) or nil
				Materialist:SettingsChanged()
			end
			altChecks[i] = cb
		end
		cb.guid = alt.guid
		cb:ClearAllPoints()
		cb:SetPoint("TOPLEFT", 10, y)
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
	altEmpty:ClearAllPoints()
	altEmpty:SetPoint("TOPLEFT", 4, y)
	altEmpty:SetShown(#alts == 0)
	if #alts == 0 then
		y = y - (altEmpty:GetStringHeight() + 8)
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
	for _, box in ipairs(v.nameBoxes) do
		if not box:HasFocus() then
			box:SetText(S()[box.key] or "")
		end
	end
	local n = 0
	for _ in pairs(MaterialistDB.overrides) do
		n = n + 1
	end
	v.sourceButton:SetText(Materialist.AHSourceLabel(S().ahSource))
	v.skinButton:SetText(Skin.Label(S().skin))
	FitButton(v.skinButton, 190)
	v.reloadButton:SetShown(Skin.NeedsReload())
	v.clearOverrides:SetText(("Clear my item overrides (%d)"):format(n))
	v.clearOverrides:SetEnabled(n > 0)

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
	local y, hi, ci = v.catTop, 0, 0
	for _, key in ipairs(keys) do
		local cats = Materialist.GetUntrainedCategories(key)
		if #cats > 0 then
			hi = hi + 1
			local h = catHeaders[hi]
			if not h then
				h = Text(v.content, "GameFontNormalSmall")
				catHeaders[hi] = h
			end
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", 4, y)
			h:SetText(profs[key].name or key)
			h:Show()
			y = y - 18
			for _, cat in ipairs(cats) do
				ci = ci + 1
				local cb = catChecks[ci]
				if not cb then
					cb = CreateCheck(
						v.content,
						"",
						"Unticked: this category's untrained recipes no longer keep their materials."
					)
					cb.setter = function(val)
						S().excludedCats[cb.catKey] = (not val) or nil
						Materialist:SettingsChanged()
					end
					catChecks[ci] = cb
				end
				cb.catKey = cat.key
				cb:ClearAllPoints()
				cb:SetPoint("TOPLEFT", 10, y)
				SetCheckLabel(cb, ("%s |cff888888(%d recipe%s)|r"):format(cat.name, cat.count, cat.count == 1 and "" or "s"))
				cb:SetChecked(not excluded[cat.key])
				cb:Show()
				y = y - 22
			end
		end
	end
	for i = hi + 1, #catHeaders do
		catHeaders[i]:Hide()
	end
	for i = ci + 1, #catChecks do
		catChecks[i]:Hide()
	end
	v.catEmpty:SetShown(hi == 0)
	if hi == 0 then
		y = y - 20
	end
	y = RefreshAltList(v, y - 8)
	v.content:SetHeight(-y + 10)
end

local function SetAHSource(choice)
	S().ahSource = choice
	Materialist:SettingsChanged()
end

-- Without the game's menus, each click moves on to the next choice.
local function OpenSourceMenu(owner)
	local choices = Materialist.AH_SOURCES
	if not (MenuUtil and MenuUtil.CreateContextMenu) then
		local at = 1
		for i, c in ipairs(choices) do
			if c == S().ahSource then
				at = i
			end
		end
		SetAHSource(choices[at % #choices + 1])
		return
	end
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle("AH prices from")
		for _, c in ipairs(choices) do
			local label = Materialist.AHSourceLabel(c)
			if c == S().ahSource then
				label = label .. "  (chosen)"
			end
			root:CreateButton(label, function()
				SetAHSource(c)
			end)
		end
	end)
end

-- Without the game's menus, each click moves on to the next choice.
local function OpenSkinMenu(owner)
	local choices = Skin.Offered(S().skin)
	if not (MenuUtil and MenuUtil.CreateContextMenu) then
		local at = 1
		for i, c in ipairs(choices) do
			if c == S().skin then
				at = i
			end
		end
		Skin.Set(choices[at % #choices + 1])
		return
	end
	MenuUtil.CreateContextMenu(owner, function(_, root)
		root:CreateTitle("Window skin")
		for _, c in ipairs(choices) do
			local label = Skin.Label(c)
			if c == S().skin then
				label = label .. "  (chosen)"
			end
			root:CreateButton(label, function()
				Skin.Set(c)
			end)
		end
	end)
end

local function BuildOptionsView()
	local v = CreateFrame("Frame", nil, panel)
	local side, bottom = Skin.Margins()
	v:SetPoint("TOPLEFT", side, -58)
	v:SetPoint("BOTTOMRIGHT", -side, bottom)
	v:Hide()
	optionsView = v

	local scroll = CreateFrame("ScrollFrame", "MaterialistOptionsScroll", v, "UIPanelScrollFrameTemplate")
	scroll:SetPoint("TOPLEFT")
	scroll:SetPoint("BOTTOMRIGHT", -24, 0)
	local content = CreateFrame("Frame", nil, scroll)
	content:SetSize(PANEL_W - 60, 1)
	scroll:SetScrollChild(content)
	v.content = content
	Skin.ScrollFrame(scroll)
	v.checks = {}

	local y = -2
	local function Header(text)
		local fs = Text(content, "GameFontNormal")
		fs:SetPoint("TOPLEFT", 2, y)
		fs:SetText(text)
		y = y - 22
	end
	local function Note(text)
		local fs = Text(content, "GameFontDisableSmall")
		fs:SetPoint("TOPLEFT", 4, y)
		fs:SetWidth(PANEL_W - 80)
		fs:SetJustifyH("LEFT")
		fs:SetText(text)
		y = y - (fs:GetStringHeight() + 8)
	end
	local function Toggle(key, label, tip)
		local cb = CreateCheck(content, label, tip)
		cb:SetPoint("TOPLEFT", 0, y)
		cb.getter = function()
			return S()[key]
		end
		cb.setter = function(val)
			S()[key] = val
			Materialist:SettingsChanged()
		end
		v.checks[#v.checks + 1] = cb
		y = y - 24
	end
	v.numbers = {}
	local function Number(key, label, note, minimum)
		local fs = Text(content, "GameFontHighlightSmall")
		fs:SetPoint("TOPLEFT", 26, y - 4)
		fs:SetText(label)
		local box = CreateFrame("EditBox", nil, content, "InputBoxTemplate")
		box:SetSize(44, 20)
		box:SetPoint("LEFT", fs, "RIGHT", 10, 0)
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
		local after = Text(content, "GameFontDisableSmall")
		after:SetPoint("LEFT", box, "RIGHT", 6, 0)
		after:SetText(note)
		v.numbers[#v.numbers + 1] = box
		y = y - 30
	end

	Header("Marking")
	Toggle(
		"enabled",
		"Mark items in my bags",
		"A coin in the corner: sell. A pocket watch: keep. Works with any bag addon whose slots use the game's own item buttons, which is nearly all of them."
	)
	Toggle(
		"markNeeded",
		"Mark Needed items with their profession's icon",
		"Items a recipe you know still levels up from, and tools like enchanting rods, get the icon of the profession that needs them. Corner-icon style only."
	)
	Toggle(
		"borderMarks",
		"Use coloured borders instead of corner icons",
		"Borders are easier to spot at a glance but sit where bag addons show item quality. Pink: sell. Teal: keep. Change them with /materialist color and keepcolor."
	)
	Toggle("tooltipHint", "Show the verdict in item tooltips", "Says Sell, Keep or Needed, and which recipes are the reason.")
	Toggle(
		"markQuestItems",
		"Mark quest items I'm done with",
		"Red X: it starts a quest you've already completed. Yellow ?: none of the quests in your log mention it, so it's probably left over from an abandoned quest. Check those before deleting: a quest can use an item without naming it."
	)
	local showHidden = CreateCheck(content, "Show hidden items in the list", "Items you've hidden with right-click show up again, dimmed, so you can un-hide them.")
	showHidden:SetPoint("TOPLEFT", 0, y)
	showHidden.getter = function()
		return S().filters.hidden
	end
	showHidden.setter = function(val)
		S().filters.hidden = val
		Materialist:RefreshListPanel()
	end
	v.checks[#v.checks + 1] = showHidden
	y = y - 24

	Header("What counts")
	Toggle(
		"includeUntrained",
		"Keep materials for recipes I haven't trained",
		"Untick to judge only by recipes you know. Or untick single categories at the bottom."
	)
	Number("keepHorizon", "Only if they go grey within", "points (0 = no limit)", 0)
	Toggle(
		"includeSoD",
		"Also keep materials for Season of Discovery recipes",
		"The game files some recipes under a Season of Discovery category. It's unclear whether WoW Forever lets you learn them, so they're left out unless you tick this. Ones you've learned always count."
	)
	Toggle(
		"ignoreNonMaterials",
		"Ignore potions, gear and other non-materials",
		"Some recipes take potions or other consumables. With this on those are left alone, since you probably want them for their own sake. Raw fish and meat still count."
	)
	Toggle(
		"flagUnused",
		"Flag trade goods none of my professions use",
		"Only once every crafting profession you have has been scanned."
	)
	Toggle(
		"disableAtMax",
		"Ignore a profession once it's maxed",
		"At max skill every recipe is grey, so all of its materials would read as Sell."
	)

	Number("maxSkill", "Maxed means skill", "(a tier cap like 75/75 isn't maxed)", 1)

	Header("Bank and other characters")
	Toggle(
		"includeBank",
		"Include my bank in the list",
		"Shows what's in your bank next to what's in your bags. Materialist remembers the bank from your last visit, so it's listed even when you're not there."
	)
	Toggle(
		"useAlts",
		"Check my other characters' professions",
		"An item this character doesn't need, but another of yours does, shows as Mail instead of Sell. Each character has to log in and scan once. Only characters you can mail count: same faction, same or connected realm."
	)
	Note(
		"At the bank, the Items view has Put in bank and Take from bank buttons. Pick a verdict, e.g. Keep, and every stack of it moves across."
	)

	Header("Mailing")
	Note(
		"At the mailbox, the Items view shows a Mail button for each character you have items for. A click fills in the name and attaches the items; you press Send. Items marked Mail go to the character that wants them. Type names in full, first name and surname."
	)
	v.nameBoxes = {}
	local function NameBox(key, label)
		local fs = Text(content, "GameFontHighlightSmall")
		fs:SetPoint("TOPLEFT", 26, y - 4)
		fs:SetText(label)
		local box = CreateFrame("EditBox", nil, content, "InputBoxTemplate")
		box:SetSize(120, 20)
		box:SetPoint("LEFT", fs, "RIGHT", 10, 0)
		box:SetAutoFocus(false)
		Skin.EditBox(box, true)
		box:SetMaxLetters(48)
		box.key = key
		box:SetScript("OnEnterPressed", function(self)
			self:ClearFocus()
		end)
		box:SetScript("OnEscapePressed", function(self)
			self:SetText(S()[key] or "")
			self:ClearFocus()
		end)
		box:SetScript("OnEditFocusLost", function(self)
			local name = (self:GetText() or ""):match("^%s*(.-)%s*$")
			if name ~= S()[key] then
				S()[key] = name
				Materialist:RefreshListPanel()
			end
			self:SetText(S()[key])
		end)
		local after = Text(content, "GameFontDisableSmall")
		after:SetPoint("LEFT", box, "RIGHT", 6, 0)
		after:SetText("(empty = none)")
		v.nameBoxes[#v.nameBoxes + 1] = box
		y = y - 30
	end
	NameBox("bankAlt", "Bank alt")
	for _, def in ipairs({
		{ "keep", "Send Keep items to the bank alt" },
		{ "safe", "Send Sell items to the bank alt" },
		{ "unused", "Send Unused items to the bank alt" },
	}) do
		local key = def[1]
		local cb = CreateCheck(content, def[2], "Only items no other character of yours wants; those go to that character instead.")
		cb:SetPoint("TOPLEFT", 0, y)
		cb.getter = function()
			return S().bankAltSends[key]
		end
		cb.setter = function(val)
			S().bankAltSends[key] = val
			Materialist:RefreshListPanel()
		end
		v.checks[#v.checks + 1] = cb
		y = y - 24
	end
	NameBox("gearTo", "Unbound gear to")
	Note(
		"Weapons and armour, green or better, that aren't soulbound: Bind on Equip gear for your enchanter to disenchant, say. It gets its own BoE button at the mailbox, apart from the Mail button, even if it's your bank alt. Hover it to see what it will attach, and click an attachment to take it back off before pressing Send."
	)

	Header("Auction house")
	Toggle(
		"markVendor",
		"Flag items that sell for more at a vendor than on the AH",
		"Compares what a vendor pays with the AH price less its 5% cut. Any item you could sell counts, not only materials; ones you're keeping never do. The mark is a small vendor bag."
	)
	local sourceLabel = Text(content, "GameFontHighlightSmall")
	sourceLabel:SetPoint("TOPLEFT", 26, y - 4)
	sourceLabel:SetText("AH prices from")
	local source = MakeButton(content, "", 190)
	source:SetPoint("LEFT", sourceLabel, "RIGHT", 10, 0)
	source:SetScript("OnClick", OpenSourceMenu)
	v.sourceButton = source
	y = y - 30
	Toggle(
		"vendorGuard",
		"Don't vendor what the AH pays more for",
		"At a vendor, items whose AH price, less its 5% cut, beats what the vendor pays get no Sell button (a grey AH sits there instead; hover it for the prices), and Sell all leaves them. Items with no AH price yet can still be sold, so check AH prices first."
	)
	Note(
		"Newest available uses whichever price is most recent: Materialist's own check, or AuctionMaster or Auctionator if you have them. At the auction house the Items view has a Check AH prices button that searches each item you could sell, about one a second. Searches you make there yourself count too."
	)

	Header("Containers")
	Toggle(
		"autoOpenContainers",
		"Open clams and other containers when they reach my bags",
		"Anything that says <Right Click to Open>: clams, pouches, satchels, a lockbox once it's picked. Gift-wrapped items stay shut."
	)
	Note(
		"One at a time, and only while you're free: not in combat, while casting or looting, or at a vendor, mailbox, bank, auction house or trade window, where using an item would sell it or hand it over instead. It carries on once you're done. If EllesmereUI's Auto Open Containers is on, EllesmereUI does the opening instead."
	)

	Header("Window skin")
	local skinLabel = Text(content, "GameFontHighlightSmall")
	skinLabel:SetPoint("TOPLEFT", 26, y - 4)
	skinLabel:SetText("Skin")
	local skin = MakeButton(content, "", 190)
	skin:SetPoint("LEFT", skinLabel, "RIGHT", 10, 0)
	skin:SetScript("OnClick", OpenSkinMenu)
	v.skinButton = skin
	local reload = MakeButton(content, "Reload to apply", 120)
	reload:SetPoint("LEFT", skin, "RIGHT", 6, 0)
	reload:SetScript("OnClick", function()
		ReloadUI()
	end)
	v.reloadButton = reload
	y = y - 30
	Note(
		"Modern is flat and dark. WoW Forever is the game's own look, and Classic the vanilla dialog box with its banner. With EllesmereUI or ElvUI installed, the window can wear its skin instead. EllesmereUI's skin needs its Blizzard Skins+ module; without it, you get Modern in EllesmereUI's colours and font. Automatic matches your UI: EllesmereUI's look, or ElvUI's, or WoW Forever without either. A new skin goes on when you reload."
	)

	Header("Open this window automatically at")
	Toggle("autoOpenAH", "The auction house")
	Toggle("autoOpenMerchant", "A vendor")
	Toggle("autoOpenMail", "A mailbox")
	Toggle("autoOpenBank", "The bank")
	Toggle(
		"closeOnLeave",
		"Close it when I leave, even if I opened it myself",
		"Walking away from the auction house, a vendor, a mailbox or the bank closes this window. Without this, it closes only if it opened itself there."
	)

	local clear = MakeButton(content, "Clear my item overrides", 220)
	clear:SetPoint("TOPLEFT", 4, y - 4)
	clear:SetScript("OnClick", function()
		wipe(MaterialistDB.overrides)
		Materialist:SettingsChanged()
	end)
	v.clearOverrides = clear
	y = y - 36

	Header("Untrained recipe categories")
	Note(
		"Untick a category to stop keeping materials for it, e.g. Camping if you'll never build those. Hover a Keep item to see which recipes are holding on to it."
	)
	v.catTop = y
	v.catEmpty = Text(content, "GameFontDisableSmall")
	v.catEmpty:SetPoint("TOPLEFT", 4, y)
	v.catEmpty:SetText("Scan a profession to see its categories here.")
end

----------------------------------------------------------------------------
-- Window
----------------------------------------------------------------------------
local function RefreshCurrent()
	if not (panel and panel:IsShown()) then
		return
	end
	if panel.view == "options" then
		RefreshOptions()
	else
		RefreshProfessions()
		RefreshItems()
	end
end

local function ShowView(name)
	panel.view = name
	itemsView:SetShown(name == "items")
	optionsView:SetShown(name == "options")
	Skin.SelectTab(panel.itemsTab, name == "items")
	Skin.SelectTab(panel.optionsTab, name == "options")
	RefreshCurrent()
end

local function BuildPanel()
	if panel then
		return
	end
	Skin.Start()
	panel = CreateFrame("Frame", "MaterialistFrame", UIParent, "BasicFrameTemplateWithInset")
	panel:SetSize(PANEL_W, PANEL_H)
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
	panel:SetScript("OnDragStart", panel.StartMoving)
	panel:SetScript("OnDragStop", function(self)
		self:StopMovingOrSizing()
		local point, _, relPoint, x, y = self:GetPoint()
		S().point = { point, relPoint, x, y }
	end)
	panel.TitleText:SetText("Materialist")
	panel:Hide()
	tinsert(UISpecialFrames, "MaterialistFrame")

	panel.itemsTab = MakeTab(panel, "Items", 90)
	panel.itemsTab:SetPoint("TOPLEFT", (Skin.Margins()), -30)
	panel.itemsTab:SetScript("OnClick", function()
		ShowView("items")
	end)
	panel.optionsTab = MakeTab(panel, "Options", 90)
	panel.optionsTab:SetPoint("LEFT", panel.itemsTab, "RIGHT", 4, 0)
	panel.optionsTab:SetScript("OnClick", function()
		ShowView("options")
	end)

	BuildItemsView()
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

function Materialist:AutoOpenPanel(open)
	visiting = true
	if open == false then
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
