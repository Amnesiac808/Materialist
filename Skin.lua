-- The window's look. Materialist draws three of its own:
--   WoW Forever: the game's own window, buttons and boxes, as they come.
--   Modern: flat and dark, with thin borders and a green accent.
--   Classic: the vanilla dialog box, a dark background in a stone border
--     with the title on a banner across the top. It's all art that ships
--     with the game.
-- And it hands the window to a UI suite's own skinning when there is one:
--   EllesmereUI, through its skinning API (SKINNING_API.md in EllesmereUI).
--     It can be switched off there, under Blizzard Skins+ > Window Skins >
--     Third-Party Addons.
--   ElvUI, through its Skins module, the way ElvUI skins the game's windows.
-- The "auto" setting picks whichever matches your UI: EllesmereUI's own look
-- if you have it, ElvUI if you have that, otherwise WoW Forever. The skin
-- is picked when the window is first built, so once it has been opened a
-- new choice needs a /reload.

local Skin = {}
Materialist.Skin = Skin

Skin.CHOICES = { "auto", "modern", "forever", "classic", "ellesmere", "elvui" }
local NAMES = {
	modern = "Modern",
	forever = "WoW Forever",
	classic = "Classic",
	ellesmere = "EllesmereUI",
	elvui = "ElvUI",
}

local WHITE = "Interface\\Buttons\\WHITE8x8"
local SIDES = { "TOP", "BOTTOM", "LEFT", "RIGHT" }

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

-- A skin call that goes wrong leaves that part of the window as the game
-- drew it, and says so once.
local warned = false
local function Guard(fn, ...)
	local ok, err = pcall(fn, ...)
	if not ok and not warned then
		warned = true
		Say("the window skin hit a problem; parts of the window keep the WoW Forever look. " .. tostring(err))
	end
	return ok
end

----------------------------------------------------------------------------
-- Skinning addons
----------------------------------------------------------------------------
local eui -- EllesmereUI's skinning API, once it has handed it over (at login)

if _G.EllesmereUI and EllesmereUI.RegisterSkin then
	EllesmereUI.RegisterSkin("Materialist", function(api)
		eui = api
	end)
end

local function EUIInstalled()
	return _G.EllesmereUI ~= nil and type(EllesmereUI.RegisterSkin) == "function"
end

-- EllesmereUI's skinning API comes with its Blizzard Skins+ module. With
-- that module loaded and no skin handed over, Materialist is switched off
-- in its Third-Party Addons list.
local function EUISkinsLoaded()
	local loaded = C_AddOns and C_AddOns.IsAddOnLoaded
	if loaded then
		local ok, yes = pcall(loaded, "EllesmereUIBlizzardSkin")
		if ok and yes then
			return true
		end
	end
	return _G.EllesmereUI ~= nil and EllesmereUI._DispatchSkinRegistration ~= nil
end

-- EllesmereUI's accent colour, UI font and its outline, from its core
-- module, for drawing the Modern skin in them.
local function EUIColours()
	local eu = _G.EllesmereUI
	if type(eu) ~= "table" then
		return nil
	end
	local c = eu.ELLESMERE_GREEN
	local accent = type(c) == "table" and type(c.r) == "number" and { c.r, c.g, c.b } or nil
	local font, flags
	if type(eu.GetFontPath) == "function" then
		local ok, path = pcall(eu.GetFontPath)
		font = ok and type(path) == "string" and path or nil
	end
	if font and type(eu.GetFontOutlineFlag) == "function" then
		local ok, flag = pcall(eu.GetFontOutlineFlag)
		flags = ok and type(flag) == "string" and flag or ""
	end
	return accent, font, flags
end

-- EllesmereUI's look this session: "eui", "blizzard", "classic" or
-- "forever"; false when its modules wear different looks, nil when it can't
-- say.
local function EUILook()
	local fn = _G.EllesmereUI and EllesmereUI.RenderedLook
	if type(fn) ~= "function" then
		return nil
	end
	local ok, look = pcall(fn)
	if ok then
		return look
	end
end

-- ElvUI's engine and its Skins module, once ElvUI is up.
local function Elv()
	local elv = _G.ElvUI
	local E = type(elv) == "table" and elv[1]
	if type(E) ~= "table" or type(E.GetModule) ~= "function" then
		return nil
	end
	local ok, S = pcall(E.GetModule, E, "Skins", true)
	if ok and type(S) == "table" and type(S.HandleButton) == "function" then
		return S, E
	end
end

local function EUICall(name, ...)
	local fn = eui and eui[name]
	if type(fn) == "function" then
		Guard(fn, ...)
	end
end

local function ElvCall(name, ...)
	local S = Elv()
	local fn = S and S[name]
	if type(fn) == "function" then
		Guard(fn, S, ...)
	end
end

----------------------------------------------------------------------------
-- Choosing
----------------------------------------------------------------------------
-- What a setting comes to this session: the skin, and for Modern
-- "ellesmere" when it's drawn in EllesmereUI's colours and font. That's
-- what EllesmereUI gets without its Blizzard Skins+ module, which is where
-- its skinning API lives.
function Skin.Choose(choice)
	if choice == "forever" or choice == "classic" or choice == "modern" then
		return choice
	elseif choice == "ellesmere" then
		if eui then
			return "ellesmere"
		elseif EUIInstalled() and not EUISkinsLoaded() then
			return "modern", "ellesmere"
		end
		return "forever"
	elseif choice == "elvui" then
		return Elv() and "elvui" or "forever"
	end
	if EUIInstalled() then
		local look = EUILook()
		if look == "classic" then
			return "classic"
		elseif look == "blizzard" or look == "forever" then
			return "forever"
		elseif eui then
			return "ellesmere"
		elseif not EUISkinsLoaded() then
			return "modern", "ellesmere"
		end
		-- Otherwise Materialist is switched off in its Third-Party list.
	end
	if Elv() then
		return "elvui"
	end
	return "forever"
end

local function Name(skin, tint)
	if tint == "ellesmere" then
		return "EllesmereUI colours"
	end
	return NAMES[skin]
end

function Skin.Label(choice)
	if choice == "ellesmere" then
		if not EUIInstalled() then
			return "EllesmereUI (not installed)"
		elseif not eui and EUISkinsLoaded() then
			return "EllesmereUI (switched off there)"
		end
		return Name(Skin.Choose(choice))
	elseif choice == "elvui" and not Elv() then
		return "ElvUI (not installed)"
	elseif choice == "auto" then
		return "Automatic: " .. Name(Skin.Choose("auto"))
	end
	return NAMES[choice] or tostring(choice)
end

-- The choices worth offering: a skinning addon only when it's installed,
-- or already chosen.
function Skin.Offered(current)
	local list = {}
	for _, choice in ipairs(Skin.CHOICES) do
		local missing = (choice == "ellesmere" and not EUIInstalled()) or (choice == "elvui" and not Elv())
		if not missing or choice == current then
			list[#list + 1] = choice
		end
	end
	return list
end

-- Picks the skin for this session; the window calls it as it's built.
local tintAccent, tintFont, tintFlags

function Skin.Start()
	if not Skin.active then
		Skin.active, Skin.tint = Skin.Choose(MaterialistDB.settings.skin)
		if Skin.tint == "ellesmere" then
			tintAccent, tintFont, tintFlags = EUIColours()
		end
	end
	return Skin.active
end

-- Whether the window wears a different skin from the one chosen now.
function Skin.NeedsReload()
	if Skin.active == nil then
		return false
	end
	local skin, tint = Skin.Choose(MaterialistDB.settings.skin)
	return skin ~= Skin.active or tint ~= Skin.tint
end

function Skin.Set(choice)
	MaterialistDB.settings.skin = choice
	local label = Skin.Label(choice)
	if Skin.NeedsReload() then
		Say(("window skin: %s. Type /reload to put it on."):format(label))
	else
		Say(("window skin: %s."):format(label))
	end
	Materialist:RefreshListPanel()
end

----------------------------------------------------------------------------
-- Drawing helpers
----------------------------------------------------------------------------
local function Fade(frame)
	if not (frame and frame.GetRegions) then
		return
	end
	for _, region in ipairs({ frame:GetRegions() }) do
		if region.GetObjectType and region:GetObjectType() == "Texture" then
			region:SetAlpha(0)
		end
	end
end

-- The window template's own art, before the window has anything of its own.
local function FadeTemplate(panel)
	Fade(panel)
	for _, child in ipairs({ panel:GetChildren() }) do
		if child ~= panel.CloseButton then
			Fade(child)
			Fade(child.NineSlice)
		end
	end
end

-- One screen pixel, in the frame's units.
local function Pixel(frame)
	if PixelUtil and PixelUtil.GetNearestPixelSize and frame.GetEffectiveScale then
		local ok, size = pcall(PixelUtil.GetNearestPixelSize, 1, frame:GetEffectiveScale(), 1)
		if ok and type(size) == "number" and size > 0 then
			return size
		end
	end
	return 1
end

local function Fill(frame, layer, sublevel, color)
	local t = frame:CreateTexture(nil, layer, nil, sublevel)
	t:SetColorTexture(color[1], color[2], color[3], color[4] or 1)
	return t
end

-- A flat background with a 1-pixel border, drawn on the frame itself so
-- its own text stays on top. place anchors the background; it fills the
-- frame without one.
local function Flat(frame, bg, edge, place)
	local back = Fill(frame, "BACKGROUND", -7, bg)
	if place then
		place(back)
	else
		back:SetAllPoints()
	end
	local px = Pixel(frame)
	for _, side in ipairs(SIDES) do
		local line = Fill(frame, "BORDER", 7, edge)
		if side == "TOP" or side == "BOTTOM" then
			line:SetPoint(side .. "LEFT", back)
			line:SetPoint(side .. "RIGHT", back)
			line:SetHeight(px)
		else
			line:SetPoint("TOP" .. side, back)
			line:SetPoint("BOTTOM" .. side, back)
			line:SetWidth(px)
		end
	end
	return back
end

local function Backdrop(parent)
	return CreateFrame("Frame", nil, parent, BackdropTemplateMixin and "BackdropTemplate" or nil)
end

-- A frame behind a scrolling list and its scroll bar, to draw a box on.
local function ListBox(scroll)
	local box = Backdrop(scroll:GetParent())
	box:SetPoint("TOPLEFT", scroll, "TOPLEFT", -4, 4)
	box:SetPoint("BOTTOMRIGHT", scroll, "BOTTOMRIGHT", 26, -4)
	box:SetFrameLevel(math.max(0, scroll:GetFrameLevel() - 1))
	return box
end

local function ScrollBarOf(scroll)
	local name = scroll:GetName()
	return scroll.ScrollBar or (name and _G[name .. "ScrollBar"])
end

-- The game's older scroll bar (a slider with arrow buttons): arrows and
-- track faded, a thin thumb.
local function FlatSlider(bar, r, g, b, a)
	Fade(bar)
	for _, key in ipairs({ "ScrollUpButton", "ScrollDownButton" }) do
		if bar[key] then
			bar[key]:SetAlpha(0)
		end
	end
	local thumb = bar.GetThumbTexture and bar:GetThumbTexture()
	if thumb then
		thumb:SetColorTexture(r, g, b, a)
		thumb:SetWidth(4)
		thumb:SetAlpha(1)
	end
end

-- An accent line along the bottom of a tab, shown on the open one.
local underlines = {}
local function Underline(tab, color)
	local line = tab:CreateTexture(nil, "OVERLAY")
	line:SetColorTexture(color[1], color[2], color[3], 1)
	local px = Pixel(tab)
	line:SetPoint("BOTTOMLEFT", px, px)
	line:SetPoint("BOTTOMRIGHT", -px, px)
	line:SetHeight(px)
	line:Hide()
	underlines[tab] = line
end

local function ShowUnderline(tab, selected)
	local line = underlines[tab]
	if line then
		line:SetShown(selected and true or false)
	end
end

----------------------------------------------------------------------------
-- Classic
----------------------------------------------------------------------------
local DIALOG = {
	bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background",
	edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border",
	tile = true,
	tileSize = 32,
	edgeSize = 32,
	insets = { left = 11, right = 12, top = 12, bottom = 11 },
}
local BOX = {
	bgFile = "Interface\\Tooltips\\UI-Tooltip-Background",
	edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border",
	tile = true,
	tileSize = 16,
	edgeSize = 16,
	insets = { left = 4, right = 4, top = 4, bottom = 4 },
}
-- The banner: a 256x64 sheet whose top 40 rows hold it, a little left of
-- centre, cut into two end caps and a middle that stretches to fit the
-- title.
local HEADER = "Interface\\DialogFrame\\UI-DialogBox-Header"
local HEADER_H, CAP_W = 40, 26
local CUT = { 0.21, 0.31, 0.67, 0.77 } -- left cap | middle | right cap

local function BannerPiece(art, left, right)
	local t = art:CreateTexture(nil, "ARTWORK")
	t:SetTexture(HEADER)
	t:SetTexCoord(left, right, 0, 0.63)
	t:SetHeight(HEADER_H)
	return t
end

local classic = {}

function classic.Window(panel, title)
	FadeTemplate(panel)
	if panel.TitleText then
		panel.TitleText:SetAlpha(0)
	end
	local art = Backdrop(panel)
	art:SetAllPoints()
	art:SetFrameLevel(panel:GetFrameLevel())
	if art.SetBackdrop then
		art:SetBackdrop(DIALOG)
	end
	local text = art:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	text:SetText(title)
	local mid = BannerPiece(art, CUT[2], CUT[3])
	mid:SetPoint("TOP", 0, 12)
	mid:SetWidth(math.max(100, (text:GetStringWidth() or 0) + 24))
	local left = BannerPiece(art, CUT[1], CUT[2])
	left:SetWidth(CAP_W)
	left:SetPoint("RIGHT", mid, "LEFT")
	local right = BannerPiece(art, CUT[3], CUT[4])
	right:SetWidth(CAP_W)
	right:SetPoint("LEFT", mid, "RIGHT")
	text:SetPoint("TOP", mid, "TOP", 0, -14)
	if panel.CloseButton then
		panel.CloseButton:ClearAllPoints()
		panel.CloseButton:SetPoint("TOPRIGHT", -5, -5)
	end
end

function classic.ScrollFrame(scroll, bare)
	if bare then
		return
	end
	local box = ListBox(scroll)
	if box.SetBackdrop then
		box:SetBackdrop(BOX)
		box:SetBackdropColor(0, 0, 0, 0.45)
		box:SetBackdropBorderColor(0.6, 0.6, 0.6, 1)
	end
end

classic.margins = { 18, 16 } -- clear of the thicker border

----------------------------------------------------------------------------
-- Modern
----------------------------------------------------------------------------
local M = {
	window = { 0.07, 0.07, 0.08, 0.95 },
	titleBar = { 0.035, 0.035, 0.04, 1 },
	edge = { 0, 0, 0, 1 },
	list = { 0.025, 0.025, 0.03, 0.75 },
	listEdge = { 0.17, 0.17, 0.19, 1 },
	button = { 0.15, 0.15, 0.17, 1 },
	pressed = { 0.1, 0.1, 0.11, 1 },
	input = { 0.03, 0.03, 0.035, 1 },
	accent = { 0.2, 0.82, 0.58 }, -- Materialist's green
}
local TITLE_H = 24

local modern = {}

-- Materialist's green, or EllesmereUI's accent when drawn in its colours.
local function Accent()
	return tintAccent or M.accent
end

-- White button labels, grey when disabled: the game's font, or
-- EllesmereUI's.
local modernFonts = {}
local function ModernFonts(small)
	if not tintFont then
		if small then
			return "GameFontHighlightSmall", "GameFontDisableSmall"
		end
		return "GameFontHighlight", "GameFontDisable"
	end
	local size = small and 10 or 12
	if not modernFonts[size] and CreateFont then
		local on = CreateFont("MaterialistModernFont" .. size)
		on:SetFont(tintFont, size, tintFlags or "")
		on:SetTextColor(1, 1, 1)
		local off = CreateFont("MaterialistModernFontOff" .. size)
		off:SetFont(tintFont, size, tintFlags or "")
		off:SetTextColor(0.5, 0.5, 0.5)
		modernFonts[size] = { on, off }
	end
	local f = modernFonts[size]
	if f then
		return f[1], f[2]
	end
	return small and "GameFontHighlightSmall" or "GameFontHighlight", small and "GameFontDisableSmall" or "GameFontDisable"
end

function modern.Text(fontString)
	if tintFont and fontString.GetFont then
		local _, size = fontString:GetFont()
		fontString:SetFont(tintFont, size or 12, tintFlags or "")
	end
end

-- The close button's X: two thin bars, crossed.
local function CloseGlyph(button)
	Fade(button)
	button:SetSize(20, 20)
	local bars = {}
	for i, angle in ipairs({ 45, -45 }) do
		local bar = button:CreateTexture(nil, "OVERLAY")
		bar:SetColorTexture(0.75, 0.75, 0.75, 1)
		bar:SetSize(12, 1.5)
		bar:SetPoint("CENTER")
		if bar.SetRotation then
			bar:SetRotation(math.rad(angle))
		end
		bars[i] = bar
	end
	local function Tint(r, g, b)
		for _, bar in ipairs(bars) do
			bar:SetColorTexture(r, g, b, 1)
		end
	end
	button:HookScript("OnEnter", function()
		local a = Accent()
		Tint(a[1], a[2], a[3])
	end)
	button:HookScript("OnLeave", function()
		Tint(0.75, 0.75, 0.75)
	end)
end

function modern.Window(panel)
	FadeTemplate(panel)
	Flat(panel, M.window, M.edge)
	local px = Pixel(panel)
	local bar = Fill(panel, "BACKGROUND", -6, M.titleBar)
	bar:SetPoint("TOPLEFT", px, -px)
	bar:SetPoint("TOPRIGHT", -px, -px)
	bar:SetHeight(TITLE_H)
	local a = Accent()
	local line = Fill(panel, "BORDER", 6, { a[1], a[2], a[3], 0.6 })
	line:SetPoint("TOPLEFT", bar, "BOTTOMLEFT")
	line:SetPoint("TOPRIGHT", bar, "BOTTOMRIGHT")
	line:SetHeight(px)
	if panel.TitleText then
		modern.Text(panel.TitleText)
		panel.TitleText:SetTextColor(1, 1, 1)
		panel.TitleText:ClearAllPoints()
		panel.TitleText:SetPoint("CENTER", bar)
	end
	if panel.CloseButton then
		panel.CloseButton:ClearAllPoints()
		panel.CloseButton:SetPoint("RIGHT", bar, "RIGHT", -2, 0)
		CloseGlyph(panel.CloseButton)
	end
end

function modern.Button(button, small)
	Fade(button)
	local back = Flat(button, M.button, M.edge)
	local hover = button:CreateTexture(nil, "HIGHLIGHT")
	hover:SetAllPoints(back)
	hover:SetColorTexture(1, 1, 1, 0.08)
	button:HookScript("OnMouseDown", function(self)
		if self:IsEnabled() then
			back:SetColorTexture(M.pressed[1], M.pressed[2], M.pressed[3], 1)
		end
	end)
	button:HookScript("OnMouseUp", function()
		back:SetColorTexture(M.button[1], M.button[2], M.button[3], 1)
	end)
	local on, off = ModernFonts(small)
	button:SetNormalFontObject(on)
	button:SetHighlightFontObject(on)
	button:SetDisabledFontObject(off)
	if button.SetPushedTextOffset then
		button:SetPushedTextOffset(0, 0)
	end
end

function modern.Tab(button)
	modern.Button(button)
	Underline(button, Accent())
end

modern.SelectTab = ShowUnderline

function modern.Check(checkbox)
	for _, getter in ipairs({ "GetNormalTexture", "GetPushedTexture", "GetDisabledTexture" }) do
		local t = checkbox[getter] and checkbox[getter](checkbox)
		if t then
			t:SetAlpha(0)
		end
	end
	local box = Flat(checkbox, M.input, M.listEdge, function(back)
		back:SetPoint("CENTER")
		back:SetSize(14, 14)
	end)
	local function Mark(setter, getter, r, g, b, a)
		if not checkbox[setter] then
			return
		end
		checkbox[setter](checkbox, WHITE)
		local t = checkbox[getter](checkbox)
		if t then
			t:SetVertexColor(r, g, b, a)
			t:SetAlpha(1)
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", box, "TOPLEFT", 3, -3)
			t:SetPoint("BOTTOMRIGHT", box, "BOTTOMRIGHT", -3, 3)
		end
	end
	local a = Accent()
	Mark("SetCheckedTexture", "GetCheckedTexture", a[1], a[2], a[3], 1)
	Mark("SetDisabledCheckedTexture", "GetDisabledCheckedTexture", 0.4, 0.4, 0.4, 1)
	if checkbox.SetHighlightTexture then
		checkbox:SetHighlightTexture(WHITE)
		local h = checkbox:GetHighlightTexture()
		if h then
			h:SetVertexColor(1, 1, 1, 0.12)
			h:SetAlpha(1)
			h:ClearAllPoints()
			h:SetAllPoints(box)
		end
	end
end

-- The game's input boxes draw their art 5 points left of the box itself.
function modern.EditBox(box)
	local name = box.GetName and box:GetName()
	for _, key in ipairs({ "Left", "Middle", "Right" }) do
		local t = box[key] or (name and _G[name .. key])
		if type(t) == "table" and t.SetAlpha then
			t:SetAlpha(0)
		end
	end
	Flat(box, M.input, M.listEdge, function(back)
		back:SetPoint("TOPLEFT", -5, 0)
		back:SetPoint("BOTTOMRIGHT", 0, 0)
	end)
end

function modern.Icon(texture)
	texture:SetTexCoord(0.08, 0.92, 0.08, 0.92)
end

function modern.ScrollFrame(scroll, bare)
	if not bare then
		Flat(ListBox(scroll), M.list, M.listEdge)
	end
	local bar = ScrollBarOf(scroll)
	if bar and not bar.Track then
		FlatSlider(bar, 1, 1, 1, 0.25)
	end
	-- Bare: the thin bar sits just right of the scrolling area, in the
	-- window's margin or a card's padding (see Skin.BarRoom). It's made
	-- narrow, and its hidden arrow buttons stop taking clicks, so nothing of
	-- it reaches past the window's edge or under the resize corner.
	if bar and bare then
		bar:SetWidth(8)
		bar:ClearAllPoints()
		bar:SetPoint("TOPLEFT", scroll, "TOPRIGHT", 2, -4)
		bar:SetPoint("BOTTOMLEFT", scroll, "BOTTOMRIGHT", 2, 4)
		for _, key in ipairs({ "ScrollUpButton", "ScrollDownButton" }) do
			local arrow = bar[key]
			if arrow then
				arrow:SetAlpha(0)
				arrow:EnableMouse(false)
				arrow:SetSize(1, 1)
			end
		end
	end
end

----------------------------------------------------------------------------
-- EllesmereUI
----------------------------------------------------------------------------
-- Its font for button labels: white, grey when disabled.
local euiFonts = {}
local function EUIButtonFonts(size)
	if euiFonts[size] then
		return euiFonts[size][1], euiFonts[size][2]
	end
	if not (eui and eui.GetFont and CreateFont) then
		return nil
	end
	local ok, path, flags = pcall(eui.GetFont)
	if not (ok and path) then
		return nil
	end
	local on = CreateFont("MaterialistSkinFont" .. size)
	on:SetFont(path, size, flags or "")
	on:SetTextColor(1, 1, 1)
	local off = CreateFont("MaterialistSkinFontOff" .. size)
	off:SetFont(path, size, flags or "")
	off:SetTextColor(0.5, 0.5, 0.5)
	euiFonts[size] = { on, off }
	return on, off
end

local ellesmere = {}

function ellesmere.Window(panel)
	EUICall("Shell", panel)
	if panel.Inset then
		EUICall("Inset", panel.Inset)
	end
	if panel.CloseButton then
		EUICall("CloseButton", panel.CloseButton)
	end
	if panel.TitleText then
		EUICall("Font", panel.TitleText)
	end
end

function ellesmere.Button(button, small)
	EUICall("Button", button)
	local on, off = EUIButtonFonts(small and 10 or 12)
	if on then
		button:SetNormalFontObject(on)
		button:SetHighlightFontObject(on)
		button:SetDisabledFontObject(off)
	end
end

function ellesmere.Tab(button)
	EUICall("Tab", button)
end

function ellesmere.SelectTab(button, selected)
	if eui and eui.SetTabSelection then
		EUICall("SetTabSelection", button, selected and true or false)
	end
end

function ellesmere.Check(checkbox)
	EUICall("Checkbox", checkbox)
end

function ellesmere.EditBox(box, pad)
	EUICall("EditBox", box, pad and { padInput = true } or nil)
end

function ellesmere.Text(fontString)
	EUICall("Font", fontString)
end

function ellesmere.Icon(texture)
	EUICall("SquareIcon", texture)
end

function ellesmere.ScrollFrame(scroll, bare)
	if not bare then
		EUICall("Panel", ListBox(scroll), { inset = true })
	end
	local bar = ScrollBarOf(scroll)
	if not bar then
		return
	end
	if bar.Track then
		EUICall("ScrollBar", bar)
	else
		-- Its ScrollBar doesn't cover the game's older slider.
		Guard(FlatSlider, bar, 1, 1, 1, 0.3)
	end
end

----------------------------------------------------------------------------
-- ElvUI
----------------------------------------------------------------------------
local function ElvAccent()
	local _, E = Elv()
	local c = E and E.media and E.media.rgbvaluecolor
	if type(c) == "table" and c[1] then
		return { c[1], c[2], c[3] }
	end
	return M.accent
end

local elvui = {}

function elvui.Window(panel)
	ElvCall("HandleFrame", panel)
end

function elvui.Button(button)
	ElvCall("HandleButton", button)
end

function elvui.Tab(button)
	ElvCall("HandleButton", button)
	Underline(button, ElvAccent())
end

elvui.SelectTab = ShowUnderline

function elvui.Check(checkbox)
	ElvCall("HandleCheckBox", checkbox)
end

function elvui.EditBox(box)
	ElvCall("HandleEditBox", box)
end

function elvui.Icon(texture)
	ElvCall("HandleIcon", texture)
end

function elvui.ScrollFrame(scroll, bare)
	local box = not bare and ListBox(scroll)
	if box and box.SetTemplate then
		Guard(box.SetTemplate, box, "Transparent")
	end
	local bar = ScrollBarOf(scroll)
	if bar then
		ElvCall(bar.Track and "HandleTrimScrollBar" or "HandleScrollBar", bar)
	end
end

----------------------------------------------------------------------------
-- What the window calls
----------------------------------------------------------------------------
local PAINTERS = { classic = classic, modern = modern, ellesmere = ellesmere, elvui = elvui }

local function Paint(kind, ...)
	local painter = PAINTERS[Skin.active]
	local fn = painter and painter[kind]
	if fn then
		Guard(fn, ...)
		return true
	end
end

function Skin.Window(panel, title)
	Paint("Window", panel, title)
end

-- How far the views sit in from the window's sides and bottom.
function Skin.Margins()
	local painter = PAINTERS[Skin.active]
	local m = painter and painter.margins
	if m then
		return m[1], m[2]
	end
	return 12, 10
end

-- small: the little Sell buttons on the list's rows.
function Skin.Button(button, small)
	Paint("Button", button, small)
end

-- The Items / Options buttons along the top. Set their text first.
function Skin.Tab(button)
	Paint("Tab", button)
end

function Skin.SelectTab(button, selected)
	if not Paint("SelectTab", button, selected) then
		if selected then
			button:LockHighlight()
		else
			button:UnlockHighlight()
		end
	end
end

function Skin.Check(checkbox)
	Paint("Check", checkbox)
end

-- After the box is anchored. pad: an input box whose text needs room
-- before its border.
function Skin.EditBox(box, pad)
	Paint("EditBox", box, pad)
end

function Skin.Text(fontString)
	Paint("Text", fontString)
end

function Skin.Icon(texture)
	Paint("Icon", texture)
end

-- A box round a scrolling list and its scroll bar, and the bar itself.
-- bare: just the bar, for a page whose parts draw their own boxes.
function Skin.ScrollFrame(scroll, bare)
	Paint("ScrollFrame", scroll, bare)
end

----------------------------------------------------------------------------
-- Cards: each part of the Options page sits on one, a soft panel with a thin
-- edge, its title at the top above a dividing line. Drawn on the page itself,
-- so the page's controls stay on top.
----------------------------------------------------------------------------
local CARDS = {
	-- a step lighter than the window, like a raised panel
	modern = { fill = { 0.115, 0.115, 0.13, 0.95 }, edge = { 0.21, 0.21, 0.235, 1 } },
}
-- On the game's own window art, a dark wash with a faint light edge.
local CARD = { fill = { 0, 0, 0, 0.3 }, edge = { 1, 1, 1, 0.12 } }

local function CardLook()
	return CARDS[Skin.active] or CARD
end

-- How much room a bare scrolling area needs on its right for its scroll
-- bar. Modern's thin bar fits in the margin beside it.
function Skin.BarRoom()
	return Skin.active == "modern" and 0 or 24
end

-- Returns the card's background: anchor it to place the card.
function Skin.Card(parent)
	local look = CardLook()
	return Flat(parent, look.fill, look.edge, function() end)
end

-- The line under a card's title.
function Skin.Divider(parent)
	local look = CardLook()
	local line = Fill(parent, "BORDER", 6, look.edge)
	line:SetHeight(Pixel(parent))
	return line
end

-- A card's title: Materialist's green (or EllesmereUI's accent) on Modern,
-- the game's gold otherwise.
function Skin.Heading(fontString)
	if Skin.active == "modern" then
		local a = Accent()
		fontString:SetTextColor(a[1], a[2], a[3])
	end
end
