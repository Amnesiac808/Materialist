-- Marks bag slots (corner coin: sell, pocket watch: keep, vendor bag: sells
-- for more at a vendor than on the AH; or coloured borders if preferred) in
-- whatever bag addon is in use, and adds Materialist's verdict, with its
-- reasons, to item tooltips.
--
-- Bag marking isn't tied to any bag addon. Nearly all of them build their
-- slots from the game's own container item button (it's what makes clicking
-- an item use or equip it), and every one has to set a slot's icon whenever
-- its item changes. So Materialist finds those buttons itself and repaints its
-- marker each time a button's icon is set.

local markers = setmetatable({}, { __mode = "k" }) -- button -> marker
local known = setmetatable({}, { __mode = "k" }) -- button -> its icon texture
local repaintAfterCombat = false

local function ColorFor(status)
	local s = MaterialistDB.settings
	return (status == "keep" or status == "alt") and s.keepColor or s.color
end

-- Drawn on a frame of our own above the button, so the bag addon's own badges
-- and borders don't cover it.
local function NewMarker(button)
	local frame = CreateFrame("Frame", nil, button)
	frame:SetAllPoints(button)
	frame:SetFrameLevel(button:GetFrameLevel() + 10)
	local m = { frame = frame, edges = {} }

	-- Corner icon, top-right: on materials that corner is free, since bag
	-- addons put equipment-set icons there and those are gear-only.
	m.badgeBg = frame:CreateTexture(nil, "OVERLAY", nil, 5)
	m.badgeBg:SetPoint("TOPRIGHT", -1, -1)
	m.badgeBg:SetColorTexture(0, 0, 0, 0.6)
	m.badge = frame:CreateTexture(nil, "OVERLAY", nil, 6)
	m.badge:SetPoint("CENTER", m.badgeBg, "CENTER")

	-- Border style (optional): a 2px coloured border plus a faint fill.
	m.fill = frame:CreateTexture(nil, "OVERLAY", nil, 4)
	m.fill:SetAllPoints(frame)
	m.fill:SetBlendMode("ADD")
	for i = 1, 4 do
		m.edges[i] = frame:CreateTexture(nil, "OVERLAY", nil, 7)
	end
	local e = m.edges
	e[1]:SetPoint("TOPLEFT")
	e[1]:SetPoint("TOPRIGHT")
	e[1]:SetHeight(2)
	e[2]:SetPoint("BOTTOMLEFT")
	e[2]:SetPoint("BOTTOMRIGHT")
	e[2]:SetHeight(2)
	e[3]:SetPoint("TOPLEFT")
	e[3]:SetPoint("BOTTOMLEFT")
	e[3]:SetWidth(2)
	e[4]:SetPoint("TOPRIGHT")
	e[4]:SetPoint("BOTTOMRIGHT")
	e[4]:SetWidth(2)
	markers[button] = m
	return m
end

-- A bag slot is about 37 pixels; bag addons that enlarge them stay well under
-- MAX_SLOT. Anything bigger that answers GetBagID and GetID is a whole bag
-- window, not a slot: one drew a mark the size of half the window.
local MAX_SLOT = 80
local MAX_BADGE = 22

local function SlotSized(button)
	local w, h = button:GetWidth() or 0, button:GetHeight() or 0
	return w <= MAX_SLOT and h <= MAX_SLOT
end

local function PaintMarker(button, itemID, link)
	local status, entry
	if itemID and not SlotSized(button) then
		itemID = nil
	end
	if itemID and MaterialistDB.settings.enabled and not Materialist.IsHidden(itemID) then
		status, entry = Materialist.GetItemStatus(itemID)
		if Materialist.VendorVerdict(itemID, link, status) then
			status, entry = "vendor", nil
		end
	end
	local border = MaterialistDB.settings.borderMarks
	-- Borders come in two colours, sell and keep; Needed and the uncertain
	-- quest hint are icon-only.
	local iconOnly = status == "needed" or status == "questold"
	local icon = status and not (border and iconOnly) and Materialist.IconFor(status, entry)
	local m = markers[button]
	if not icon then
		if m then
			m.frame:Hide()
		end
		return
	end
	if not m then
		-- Item buttons are secure; don't add frames to them mid-fight.
		if InCombatLockdown() then
			repaintAfterCombat = true
			return
		end
		m = NewMarker(button)
	end
	if border then
		local c = ColorFor(status)
		m.fill:SetColorTexture(c[1], c[2], c[3], (c[4] or 0.55) * 0.4)
		for _, edge in ipairs(m.edges) do
			edge:SetColorTexture(c[1], c[2], c[3], 1)
		end
	else
		local width = button:GetWidth() or 0
		local size = width > 0 and math.min(MAX_BADGE, math.max(12, math.floor(width * 0.4 + 0.5))) or 14
		m.badgeBg:SetSize(size + 2, size + 2)
		m.badge:SetSize(size, size)
		m.badge:SetTexture(icon.path)
		if icon.crop then
			m.badge:SetTexCoord(0.08, 0.92, 0.08, 0.92)
		else
			m.badge:SetTexCoord(0, 1, 0, 1)
		end
	end
	m.badge:SetShown(not border)
	m.badgeBg:SetShown(not border)
	m.fill:SetShown(border)
	for _, edge in ipairs(m.edges) do
		edge:SetShown(border)
	end
	m.frame:Show()
end

----------------------------------------------------------------------------
-- Finding bag slot buttons, whichever addon made them
----------------------------------------------------------------------------
local function AsTexture(t)
	if type(t) == "table" and type(t.SetTexture) == "function" then
		return t
	end
end

local function IconOf(button)
	local icon = AsTexture(button.icon) or AsTexture(button.Icon)
	if icon then
		return icon
	end
	local name = button.GetName and button:GetName()
	return name and AsTexture(_G[name .. "IconTexture"])
end

-- The item really in the slot a button points at, and its link -- but only if
-- the button is showing that item's icon. Bag addons that display another character's bags
-- or an offline bank reuse the same bag and slot numbers for different items.
local function SlotItem(button, icon)
	local ok, bag = pcall(button.GetBagID, button)
	local slot = button:GetID()
	if not (ok and type(bag) == "number" and type(slot) == "number" and slot > 0) then
		return nil
	end
	local info = C_Container.GetContainerItemInfo(bag, slot)
	if not (info and info.itemID) then
		return nil
	end
	if icon.GetTextureFileID then
		local okShown, shown = pcall(icon.GetTextureFileID, icon)
		if okShown and shown ~= info.iconFileID then
			return nil
		end
	end
	return info.itemID, info.hyperlink
end

local function PaintButton(button)
	local icon = known[button]
	if icon then
		PaintMarker(button, SlotItem(button, icon))
	end
end

local function RepaintAll()
	if not MaterialistDB then
		return
	end
	for button in pairs(known) do
		PaintButton(button)
	end
end

local function Adopt(button)
	local icon = IconOf(button)
	if not icon then
		return
	end
	known[button] = icon
	hooksecurefunc(icon, "SetTexture", function()
		PaintButton(button)
	end)
	PaintButton(button)
end

local function Consider(f)
	if known[f] or (f.IsForbidden and f:IsForbidden()) then
		return
	end
	-- Slots are buttons (an ItemButton is one); the game's bag windows also
	-- answer GetBagID and GetID, but they're plain frames.
	if not (f.IsObjectType and f:IsObjectType("Button")) then
		return
	end
	if type(f.GetBagID) == "function" and type(f.GetID) == "function" and IconOf(f) then
		Adopt(f)
	end
end

local function Sweep()
	if not EnumerateFrames then
		return
	end
	local f = EnumerateFrames()
	while f do
		pcall(Consider, f)
		f = EnumerateFrames(f)
	end
end

-- Walking every frame takes a few milliseconds, so it only happens when new
-- slot buttons are likely: bags opening, or now and then on bag changes.
local lastSweep = -math.huge
local function SweepIfDue(minGap)
	local now = GetTime()
	if now - lastSweep >= minGap then
		lastSweep = now
		Sweep()
	end
end

local function SweepAfter(delay)
	C_Timer.After(delay, function()
		SweepIfDue(0.3)
		RepaintAll()
	end)
end

-- Bag addons build their buttons when the bags first open, often spread over
-- a few frames, so look twice.
local function OnBagsOpened()
	SweepAfter(0.1)
	SweepAfter(1)
end

local watching = false
local function WatchForBags()
	if watching then
		return
	end
	watching = true
	for _, name in ipairs({ "ToggleAllBags", "OpenAllBags", "ToggleBackpack", "OpenBackpack", "ToggleBag", "OpenBag" }) do
		if type(_G[name]) == "function" then
			hooksecurefunc(name, OnBagsOpened)
		end
	end
	local watcher = CreateFrame("Frame")
	for _, e in ipairs({
		"BANKFRAME_OPENED",
		"MERCHANT_SHOW",
		"AUCTION_HOUSE_SHOW",
		"MAIL_SHOW",
		"PLAYER_INTERACTION_MANAGER_FRAME_SHOW",
		"PLAYER_REGEN_ENABLED",
	}) do
		pcall(watcher.RegisterEvent, watcher, e)
	end
	watcher:SetScript("OnEvent", function(_, event)
		if event ~= "PLAYER_REGEN_ENABLED" then
			OnBagsOpened()
		elseif repaintAfterCombat then
			repaintAfterCombat = false
			RepaintAll()
		end
	end)
end

-- A bag addon may set a slot's icon before it points the button at the new
-- slot; one repaint just after a bag change catches that ordering.
local repaintQueued = false
local function RepaintSoon()
	if repaintQueued then
		return
	end
	repaintQueued = true
	C_Timer.After(0.1, function()
		repaintQueued = false
		RepaintAll()
	end)
end

function Materialist.BagButtonCount()
	local n = 0
	for _ in pairs(known) do
		n = n + 1
	end
	return n
end

----------------------------------------------------------------------------
-- Tooltips: work with any bag addon, since every one shows the same tooltip.
----------------------------------------------------------------------------
local VERDICT = {
	needed = { "Materialist: Needed - still gives skill-ups", 0.85, 0.85, 0.85 },
	keep = { "Materialist: Keep - an untrained recipe uses it", 1, 0.82, 0 },
	safe = { "Materialist: Sell - no recipe gives skill-ups from it now", 0.15, 1, 0.3 },
	unused = { "Materialist: Sell - none of your professions use it", 0.15, 1, 0.3 },
	alt = { "Materialist: Mail - another of your characters wants it", 0.55, 0.75, 1 },
	questdone = { "Materialist: Done - you've completed the quest this starts", 1, 0.45, 0.45 },
	questold = {
		"Materialist: Quest? - none of your current quests mention it, so it's probably left over. Check before deleting.",
		1,
		0.8,
		0.4,
	},
}
local MAX_REASONS = 3

local function AddReasons(tooltip, refs, withCategory)
	if not refs then
		return
	end
	for i = 1, math.min(#refs, MAX_REASONS) do
		local ref = refs[i]
		local text = ("    %s: %s"):format(ref.p or "?", ref.n or "?")
		if ref.via then
			text = text .. ", for " .. ref.via
		elseif withCategory then
			local extra = {}
			if ref.c and ref.c ~= "Other" then
				extra[#extra + 1] = ref.c
			end
			if ref.t then
				extra[#extra + 1] = "grey at " .. ref.t
			end
			if #extra > 0 then
				text = text .. " (" .. table.concat(extra, ", ") .. ")"
			end
		end
		tooltip:AddLine(text, 0.7, 0.7, 0.7)
	end
	if #refs > MAX_REASONS then
		tooltip:AddLine(("    +%d more"):format(#refs - MAX_REASONS), 0.7, 0.7, 0.7)
	end
end

local function AltText(alt)
	return ("%s (%s, %s)"):format(alt.name or "?", alt.p ~= "" and alt.p or "?", alt.need and "needed" or "keep")
end

local function AddAlts(tooltip, alts, prefix)
	if not alts then
		return
	end
	for i = 1, math.min(#alts, MAX_REASONS) do
		tooltip:AddLine(prefix .. AltText(alts[i]), 0.55, 0.75, 1)
	end
end

local function AddVerdictLines(tooltip, itemID, status, entry, overridden)
	local v = status and VERDICT[status]
	if not v then
		return
	end
	local icon = Materialist.InlineIcon(status, 0, entry)
	if icon ~= "" then
		icon = icon .. " "
	end
	if entry and entry.tool then
		tooltip:AddLine(("%sMaterialist: Needed - a tool %s uses"):format(icon, entry.tool), v[2], v[3], v[4])
		return
	end
	if overridden then
		tooltip:AddLine(
			("%sMaterialist: %s (your override)"):format(icon, status == "keep" and "Keep" or "Sell"),
			v[2],
			v[3],
			v[4]
		)
		return
	end
	tooltip:AddLine(icon .. v[1], v[2], v[3], v[4], true)
	if status == "alt" then
		AddAlts(tooltip, entry and entry.alts, "    ")
		return
	end
	if entry then
		if status == "needed" then
			AddReasons(tooltip, entry.need, false)
		elseif status == "keep" then
			AddReasons(tooltip, entry.keep, true)
		end
	end
	AddAlts(tooltip, Materialist.AltsFor(itemID), "    Also wanted by ")
end

local function AddVendorLines(tooltip, vend)
	local coins = Materialist.CoinText
	local icon = Materialist.InlineIcon("vendor", 0)
	tooltip:AddLine(icon .. " Materialist: Vendor - sells for more at a vendor than on the AH", 0.15, 1, 0.3, true)
	local age = Materialist.AgeText(vend.age)
	tooltip:AddLine(
		("    Vendor %s. AH %s, %s after its 5%% cut (%s%s)"):format(
			coins(vend.vendor),
			coins(vend.ah),
			coins(vend.net),
			vend.source or "?",
			age and (", " .. age) or ""
		),
		0.7,
		0.7,
		0.7,
		true
	)
end

local function AddTooltipLines(tooltip, itemID, link)
	if not (type(itemID) == "number" and MaterialistDB and MaterialistDB.settings.tooltipHint) then
		return
	end
	local status, entry, overridden = Materialist.GetItemStatus(itemID)
	AddVerdictLines(tooltip, itemID, status, entry, overridden)
	local vend = Materialist.VendorVerdict(itemID, link, status)
	if vend then
		AddVendorLines(tooltip, vend)
	end
end

local function ItemIDFromLink(link)
	local id = link and link:match("item:(%d+)")
	return id and tonumber(id)
end

local function OnItemTooltip(tooltip, data)
	if tooltip ~= GameTooltip and tooltip ~= _G.ItemRefTooltip then
		return
	end
	local itemID = data and data.id
	-- The link tells gear's item level, which its AH price depends on.
	local ok, _, link = pcall(tooltip.GetItem, tooltip)
	link = ok and type(link) == "string" and link or (data and data.hyperlink)
	if type(itemID) ~= "number" then
		itemID = ItemIDFromLink(link)
	end
	AddTooltipLines(tooltip, itemID, link)
end

local function TryHookTooltip()
	if Materialist.tooltipHooked then
		return
	end
	if _G.TooltipDataProcessor and _G.Enum and Enum.TooltipDataType then
		TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, OnItemTooltip)
		Materialist.tooltipHooked = true
	elseif _G.GameTooltip then
		GameTooltip:HookScript("OnTooltipSetItem", function(tooltip)
			OnItemTooltip(tooltip, nil)
		end)
		Materialist.tooltipHooked = true
	end
end

----------------------------------------------------------------------------
-- On every bag change: cheap -- the bag addon repaints its own slots (which
-- calls our icon hook); this just catches new buttons now and then and fixes
-- up any slot whose icon was set before it was pointed at its new slot.
function Materialist.EnsureHooked()
	TryHookTooltip()
	WatchForBags()
	SweepIfDue(5)
	RepaintSoon()
end

-- When OUR data changed (a scan, a setting, an override), nothing makes the
-- bag addon repaint, so every known slot is repainted here. force also
-- re-walks all frames straight away.
function Materialist:RefreshBags(force)
	if not MaterialistDB then
		return
	end
	TryHookTooltip()
	WatchForBags()
	SweepIfDue(force and 0 or 5)
	RepaintAll()
end
