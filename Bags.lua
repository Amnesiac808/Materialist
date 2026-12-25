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
local Place, RepaintSoon -- below

local function ColorFor(status)
	local s = MaterialistDB.settings
	return (status == "keep" or status == "alt") and s.keepColor or s.color
end

----------------------------------------------------------------------------
-- The corner icon: a dark disc in the game's thin gold ring, the picture
-- inside. AuctionMaster (12.1 and later) marks bag items the same way, in the
-- same corner and at the same size, so the two read as one set. Either one
-- alone takes the corner. With both, Materialist's sits just left of
-- AuctionMaster's, and where both say the item can go, only AuctionMaster's
-- shows, since it also says where to.
----------------------------------------------------------------------------
local RING = "Interface\\Common\\RingBorder"
local ROUND = "Interface\\CharacterFrame\\TempPortraitAlphaMask"
local WHITE = "Interface\\Buttons\\WHITE8X8"
local VENDOR = "Interface\\GossipFrame\\VendorGossipIcon"
local DISC = 0.72 -- of the ring's width: hides its dark inner edge, leaving the gold
local CROP = 0.08 -- off the edge of a spell or item icon, which fills the disc
local BASE_SIZE, BASE_SLOT = 20, 37 -- the icon on a standard bag slot
local MAX_SHARED = 28 -- the largest size AuctionMaster offers

-- Each texture rounded to whole pixels on its own would sit off-centre.
local function Unsnapped(t)
	if t.SetSnapToPixelGrid then
		t:SetSnapToPixelGrid(false)
		t:SetTexelSnappingBias(0)
	end
	return t
end

local function NewBadge(parent)
	local b = CreateFrame("Frame", nil, parent)
	b.ring = Unsnapped(b:CreateTexture(nil, "BACKGROUND"))
	b.ring:SetAllPoints()
	b.ring:SetTexture(RING)
	b.disc = Unsnapped(b:CreateTexture(nil, "BORDER"))
	b.disc:SetPoint("CENTER")
	b.disc:SetTexture(WHITE)
	b.disc:SetVertexColor(0.05, 0.05, 0.05)
	b.picture = Unsnapped(b:CreateTexture(nil, "ARTWORK"))
	-- the picture again, added as light: a dark one is brightened this way
	b.glow = Unsnapped(b:CreateTexture(nil, "ARTWORK", nil, 1))
	b.glow:SetAllPoints(b.picture)
	b.glow:SetBlendMode("ADD")
	local mask = b.CreateMaskTexture and b:CreateMaskTexture()
	if mask then
		mask:SetAllPoints(b.disc)
		mask:SetTexture(ROUND, "CLAMPTOBLACKANDWHITE", "CLAMPTOBLACKANDWHITE")
		b.disc:AddMaskTexture(mask)
		b.picture:AddMaskTexture(mask)
		b.glow:AddMaskTexture(mask)
	end
	return b
end

-- How big a picture sits in the disc: icons fill it, the rest are pictures
-- with a margin of their own. The vendor bag sits low in its file and is dark.
local function DrawBadge(b, icon, size)
	local share, crop, up, glow = 0.66, 0, 0, nil
	if icon.crop then
		share, crop = DISC, CROP
	elseif icon.path == VENDOR then
		share, up, glow = 0.68, 0.04, 0.5
	end
	b:SetSize(size, size)
	b.disc:SetSize(size * DISC, size * DISC)
	for _, t in ipairs({ b.picture, b.glow }) do
		t:SetTexture(icon.path)
		t:SetTexCoord(crop, 1 - crop, crop, 1 - crop)
	end
	b.picture:SetSize(size * share, size * share)
	b.picture:ClearAllPoints()
	b.picture:SetPoint("CENTER", 0, size * up)
	b.glow:SetAlpha(glow or 0)
	b.glow:SetShown(glow ~= nil)
end

-- AuctionMaster's icon on a button is a frame of its own there, with a disc,
-- a picture and a warning sign beside it. It's only read, never changed; when
-- it shows, hides or changes picture, Materialist's icon moves to match.
local amIcons = setmetatable({}, { __mode = "k" }) -- button -> AuctionMaster's icon
local amSize -- the size AuctionMaster draws at, once one of its icons was seen

local function AuctionMasterIcon(button, m)
	local found = amIcons[button]
	if found or not _G.AuctionMaster or type(button.GetChildren) ~= "function" then
		return found
	end
	for _, child in ipairs({ button:GetChildren() }) do
		if
			child ~= m.frame
			and type(child.disc) == "table"
			and type(child.picture) == "table"
			and type(child.warning) == "table"
		then
			amIcons[button] = child
			local function Follow()
				Place(button)
			end
			child:HookScript("OnShow", Follow)
			child:HookScript("OnHide", Follow)
			hooksecurefunc(child.picture, "SetTexture", Follow)
			return child
		end
	end
end

-- Whether a texture shows the picture at path: the game hands back a file ID
-- for a path, so the path is set on a spare texture of ours to compare.
local probe
local function Shows(texture, path)
	probe = probe or CreateFrame("Frame"):CreateTexture()
	probe:SetTexture(path)
	local want = probe:GetTexture()
	return want ~= nil and texture:GetTexture() == want
end

-- Materialist's verdicts that say the item can go: AuctionMaster's icon says
-- that too (auction it, sell it to a vendor, disenchant it), and how.
local CAN_GO = { safe = true, unused = true, questdone = true }

local function SaysTheSame(status, am)
	return CAN_GO[status] or (status == "vendor" and Shows(am.picture, VENDOR))
end

local MAX_BADGE = 22

local function BadgeSize(button)
	if amSize then
		return amSize
	end
	local width = button:GetWidth() or 0
	if width <= 0 then
		return BASE_SIZE
	end
	return math.min(MAX_BADGE, math.max(12, math.floor(width * BASE_SIZE / BASE_SLOT + 0.5)))
end

-- Puts a button's corner icon where it belongs, given AuctionMaster's.
function Place(button)
	local m = markers[button]
	if not (m and m.icon) then
		return
	end
	local am = AuctionMasterIcon(button, m)
	local amShown = am and am:IsShown()
	if amShown then
		local w = math.floor((am:GetWidth() or 0) + 0.5)
		if w >= 12 and w <= MAX_SHARED and w ~= amSize then
			amSize = w
			RepaintSoon() -- the icons on items AuctionMaster leaves alone too
		end
	end
	local b = m.badge
	if amShown and SaysTheSame(m.status, am) then
		b:Hide()
		return
	end
	DrawBadge(b, m.icon, BadgeSize(button))
	b:ClearAllPoints()
	if amShown then
		local warning = am.warning:IsShown() and am.warning or am
		b:SetPoint("RIGHT", warning, "LEFT", 2, 0)
	else
		b:SetPoint("TOPRIGHT", button, "TOPRIGHT", 1, 1)
	end
	b:Show()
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
	m.badge = NewBadge(frame)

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

local function SlotSized(button)
	local w, h = button:GetWidth() or 0, button:GetHeight() or 0
	return w <= MAX_SLOT and h <= MAX_SLOT
end

-- Marks on items the game's bag search greys out fade with them.
local FILTERED_ALPHA = 0.25

local function PaintMarker(button, itemID, link, filtered)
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
			m.icon, m.status = nil, nil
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
		m.icon, m.status = nil, nil
		m.badge:Hide()
	else
		m.icon, m.status = icon, status
		Place(button)
	end
	m.fill:SetShown(border)
	for _, edge in ipairs(m.edges) do
		edge:SetShown(border)
	end
	m.frame:SetAlpha(filtered and FILTERED_ALPHA or 1)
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
	return info.itemID, info.hyperlink, info.isFiltered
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

local adopted = 0 -- slot buttons found so far

local function Adopt(button)
	local icon = IconOf(button)
	if not icon then
		return
	end
	known[button] = icon
	adopted = adopted + 1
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

-- Finding the slot buttons means looking at every frame there is, tens of
-- thousands with a lot of addons. So a sweep does a part of them at a time,
-- one part each time the game draws, and never shows as a hitch.
local PART = 2000
local sweepAt -- the frame a sweep has got to; nil when none is running
local sweptBefore -- how many buttons were known when it started

-- Sweeps that find nothing come further and further apart, from MIN_GAP
-- seconds up to MAX_GAP. One that finds a button starts over, as more may be
-- on their way.
local MIN_GAP, MAX_GAP = 5, 300
local lastSweep, gap = -math.huge, MIN_GAP

local function SweepPart(all)
	local f, n = nil, 0
	if sweepAt then
		f = EnumerateFrames(sweepAt)
	else
		f = EnumerateFrames()
	end
	while f do
		pcall(Consider, f)
		n = n + 1
		if n >= PART and not all then
			sweepAt = f
			C_Timer.After(0, function()
				SweepPart()
			end)
			return
		end
		f = EnumerateFrames(f)
	end
	sweepAt = nil
	gap = adopted > sweptBefore and MIN_GAP or math.min(gap * 2, MAX_GAP)
end

-- all: in one go, for /mats refresh, which says how many it found.
local function Sweep(all)
	if not EnumerateFrames or (sweepAt and not all) then
		return
	end
	lastSweep = GetTime()
	sweepAt, sweptBefore = nil, adopted
	SweepPart(all)
end

local function SweepIfDue(minGap)
	if GetTime() - lastSweep >= minGap then
		Sweep()
	end
end

-- On a bag change, or when our own data changed. Bags opening is when new
-- buttons really turn up, and that has a sweep of its own.
local function SweepNowAndThen()
	if not InCombatLockdown() then
		SweepIfDue(gap)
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
		"INVENTORY_SEARCH_UPDATE",
	}) do
		pcall(watcher.RegisterEvent, watcher, e)
	end
	watcher:SetScript("OnEvent", function(_, event)
		if event == "INVENTORY_SEARCH_UPDATE" then
			RepaintAll()
		elseif event ~= "PLAYER_REGEN_ENABLED" then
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

-- AuctionMaster draws its icons a moment after the bags change, sometimes on
-- buttons it hadn't used before: look for those once it has.
local function FollowAuctionMaster()
	for button, m in pairs(markers) do
		if m.icon and not amIcons[button] then
			Place(button)
		end
	end
end

function RepaintSoon()
	if repaintQueued then
		return
	end
	repaintQueued = true
	C_Timer.After(0.1, function()
		repaintQueued = false
		RepaintAll()
		if _G.AuctionMaster then
			C_Timer.After(0.5, FollowAuctionMaster)
		end
	end)
end

function Materialist.BagButtonCount()
	return adopted
end

----------------------------------------------------------------------------
-- Tooltips: work with any bag addon, since every one shows the same tooltip.
----------------------------------------------------------------------------
local VERDICT = {
	needed = { "Materialist: Needed (still gives skill-ups)", 0.85, 0.85, 0.85 },
	keep = { "Materialist: Keep (a recipe you haven't learned uses it)", 1, 0.82, 0 },
	safe = { "Materialist: Sell (no recipe gives skill-ups from it now)", 0.15, 1, 0.3 },
	unused = { "Materialist: Sell (none of your professions use it)", 0.15, 1, 0.3 },
	alt = { "Materialist: Mail (another of your characters wants it)", 0.55, 0.75, 1 },
	questdone = { "Materialist: Done (you've finished the quests this is for)", 1, 0.45, 0.45 },
	questold = {
		"Materialist: Quest? None of your current quests mention it, so it's probably left over. Check before you delete it.",
		1,
		0.8,
		0.4,
	},
}
local MAX_REASONS = 3

-- What an item becomes when you use it (three lesser essences make a
-- greater, say): its name, once the game has loaded it.
local function TurnsInto(itemID)
	local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(itemID)
	if not name and C_Item and C_Item.RequestLoadItemDataByID then
		pcall(C_Item.RequestLoadItemDataByID, itemID)
	end
	return "turns into " .. (name or "another material")
end

local function AddReasons(tooltip, refs, withCategory)
	if not refs then
		return
	end
	for i = 1, math.min(#refs, MAX_REASONS) do
		local ref = refs[i]
		local text = ("    %s: %s"):format(ref.p or "?", ref.turns and TurnsInto(ref.turns) or ref.n or "?")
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

-- An item quests in your log ask for. The quest lines further down name the
-- quests, so they're only named here when those lines are off.
local function AddQuestNeed(tooltip, quests, icon, r, g, b)
	local first = quests[1]
	tooltip:AddLine(
		("%sMaterialist: Needed (%s)"):format(
			icon,
			#quests > 1 and ("%d quests in your log want it"):format(#quests)
				or first.need and ("a quest in your log wants %d"):format(first.need)
				or "a quest in your log wants it"
		),
		r,
		g,
		b
	)
	if MaterialistDB.settings.tooltipQuests then
		return
	end
	for i = 1, math.min(#quests, MAX_REASONS) do
		local quest = quests[i]
		local need = #quests > 1 and quest.need and (" (%d)"):format(quest.need) or ""
		tooltip:AddLine(("    %s%s"):format(quest.title or ("Quest %d"):format(quest.id), need), 0.7, 0.7, 0.7)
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
		tooltip:AddLine(("%sMaterialist: Needed (a tool for %s)"):format(icon, entry.tool), v[2], v[3], v[4])
		return
	end
	if entry and entry.quests then
		AddQuestNeed(tooltip, entry.quests, icon, v[2], v[3], v[4])
		AddAlts(tooltip, Materialist.AltsFor(itemID), "    Also wanted by ")
		return
	end
	if overridden then
		tooltip:AddLine(
			("%sMaterialist: %s (you set this)"):format(icon, status == "keep" and "Keep" or "Sell"),
			v[2],
			v[3],
			v[4]
		)
		return
	end
	local text = v[1]
	local reason = status == "questold" and Materialist.KeepReason and Materialist.KeepReason(itemID)
	if status == "questold" and Materialist.QuestUse and Materialist.QuestUse(itemID) == "later" then
		text = "Materialist: Quest? It's for a quest you haven't started."
	elseif reason then
		text = ("Materialist: Quest? None of your current quests mention it, but %s, so you may still need it."):format(reason)
	end
	tooltip:AddLine(icon .. text, v[2], v[3], v[4], true)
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
	tooltip:AddLine(icon .. " Materialist: Vendor (a vendor pays more than the auction house)", 0.15, 1, 0.3, true)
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

-- "Your other characters: Brindle 40 (30 in bank), Tansy 5". First names
-- keep it short.
local MAX_HOLDERS = 4

local function AddHeldLines(tooltip, itemID)
	local held = Materialist.HeldElsewhere(itemID)
	if #held == 0 then
		return
	end
	local parts = {}
	for i = 1, math.min(#held, MAX_HOLDERS) do
		local h = held[i]
		local text = ("%s %d"):format(Materialist.FirstName(h.name), h.bags + h.bank)
		if h.bank > 0 then
			text = text .. (h.bags > 0 and (" (%d in bank)"):format(h.bank) or " (in bank)")
		end
		parts[#parts + 1] = text
	end
	if #held > MAX_HOLDERS then
		parts[#parts + 1] = ("%d more"):format(#held - MAX_HOLDERS)
	end
	tooltip:AddLine("Your other characters: " .. table.concat(parts, ", "), 0.55, 0.75, 1, true)
end

local function AddTooltipLines(tooltip, itemID, link)
	local s = MaterialistDB and MaterialistDB.settings
	if not (type(itemID) == "number" and s and (s.tooltipHint or s.tooltipCounts or s.tooltipQuests)) then
		return
	end
	local status, entry, overridden = Materialist.GetItemStatus(itemID)
	if s.tooltipHint then
		AddVerdictLines(tooltip, itemID, status, entry, overridden)
		local vend = Materialist.VendorVerdict(itemID, link, status)
		if vend then
			AddVendorLines(tooltip, vend)
		end
	end
	if s.tooltipQuests and Materialist.AddQuestLines then
		Materialist.AddQuestLines(tooltip, itemID, Materialist.IsQuestItem(itemID))
	end
	if s.tooltipCounts then
		AddHeldLines(tooltip, itemID)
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
	SweepNowAndThen()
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
	if force then
		Sweep(true)
	else
		SweepNowAndThen()
	end
	RepaintAll()
end
