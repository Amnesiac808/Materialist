-- Auction house prices, to flag items that sell for more at a vendor than on
-- the auction house. A price comes from one of:
--   Materialist's own check: at the auction house, the window's Check AH
--     prices button searches the AH for each item in your bags you could
--     sell. Searches you make there yourself are noted too.
--   AuctionMaster or Auctionator, if installed.
-- The ahSource setting picks one, or "auto": the newest price there is.
--
-- Saved per realm and faction, newest only:
--   MaterialistDB.ahPrices["Realm-Faction"][key] = { p = copper, at = time() }
-- WoW Forever has no realms: there, Realm is the number of the rules you play
-- under (Materialist.World), as each set of rules has auction houses of its own.
-- p is per item, and 0 when the AH had none listed. key is the item ID, with
-- ":l<item level>" added for gear, which the AH lists per item level.

local AH_CUT = 0.05
local FRESH = 10 * 60 -- an item checked this recently isn't searched again
local KEEP_DAYS = 30 -- prices older than this are dropped at login
-- The server disconnects a client that searches too fast: one search at a
-- time, a pause after each answer, and only when the game says it's ready.
local PAUSE = 0.7
local RETRY = 0.25
local ANSWER_TIMEOUT = 5 -- a search for something nobody sells may get no answer
-- The price is that of the 3rd cheapest item listed, so one item listed far
-- too cheap doesn't set it.
local DEPTH = 3

local KEEPING = { needed = true, keep = true, alt = true, questdone = true, questold = true }
local SELLABLE = { safe = true, unused = true }

local GEAR = { [2] = true, [4] = true } -- weapons, armour
if Enum and Enum.ItemClass and Enum.ItemClass.Profession then
	GEAR[Enum.ItemClass.Profession] = true -- profession tools you wear
end

local function S()
	return MaterialistDB.settings
end

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

function Materialist.VendorPrice(itemID)
	local getInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
	if not (getInfo and itemID) then
		return 0
	end
	local ok, price = pcall(function()
		return select(11, getInfo(itemID))
	end)
	return ok and tonumber(price) or 0
end

function Materialist.CoinText(copper)
	local fn = (C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString) or _G.GetCoinTextureString
	if fn then
		return fn(copper)
	end
	return ("%dg %ds %dc"):format(math.floor(copper / 10000), math.floor(copper / 100) % 100, copper % 100)
end

function Materialist.AgeText(seconds)
	if not seconds then
		return nil
	end
	if seconds < 120 then
		return "just now"
	elseif seconds < 2 * 3600 then
		return ("%d min ago"):format(math.floor(seconds / 60))
	elseif seconds < 2 * 86400 then
		return ("%d h ago"):format(math.floor(seconds / 3600))
	end
	return ("%d days ago"):format(math.floor(seconds / 86400))
end

----------------------------------------------------------------------------
-- Keys
----------------------------------------------------------------------------
local function IsGear(itemID)
	local getInstant = (C_Item and C_Item.GetItemInfoInstant) or GetItemInfoInstant
	if not getInstant then
		return false
	end
	local ok, _, _, _, _, _, classID = pcall(getInstant, itemID)
	return ok and GEAR[classID] == true
end

-- nil when it can't be told yet: gear whose item level isn't known.
local function KeyFor(itemID, level)
	if not itemID then
		return nil
	end
	if IsGear(itemID) then
		level = tonumber(level)
		if not level or level <= 0 then
			return nil
		end
		return itemID .. ":l" .. math.floor(level)
	end
	return tostring(itemID)
end

local function LevelOf(link)
	local fn = (C_Item and C_Item.GetDetailedItemLevelInfo) or _G.GetDetailedItemLevelInfo
	if not (fn and link) then
		return nil
	end
	local ok, level = pcall(fn, link)
	return ok and tonumber(level) or nil
end

function Materialist.PriceKey(itemID, link)
	if IsGear(itemID) then
		return KeyFor(itemID, LevelOf(link))
	end
	return KeyFor(itemID)
end

local function House()
	local all, world = MaterialistDB.ahPrices, Materialist.World()
	local side = "-" .. (UnitFactionGroup("player") or "")
	local key = world .. side
	local house = all[key]
	if not house then
		-- Up to 1.15.0 the realm was left empty on WoW Forever. Those prices
		-- go to the first character that asks.
		house = all[side] or {}
		all[key] = house
		if world ~= "" then
			all[side] = nil
		end
	end
	return house
end

function Materialist.PrunePrices()
	local oldest = time() - KEEP_DAYS * 86400
	for _, house in pairs(MaterialistDB.ahPrices) do
		for key, e in pairs(house) do
			if type(e) ~= "table" or (e.at or 0) < oldest then
				house[key] = nil
			end
		end
	end
end

----------------------------------------------------------------------------
-- Where a price comes from
----------------------------------------------------------------------------
local function Own(itemID, link, key)
	local e = key and House()[key]
	if e then
		return e.p, math.max(0, time() - e.at)
	end
end

local function Positive(ok, value)
	return ok and type(value) == "number" and value > 0 and value or nil
end

-- AuctionMaster prices gear per item level, so gear needs the link.
local function FromAuctionMaster(itemID, link)
	local api = _G.AuctionMaster and AuctionMaster.API
	if not api then
		return nil
	end
	local item = link or itemID
	local price = api.GetLowestPrice and Positive(pcall(api.GetLowestPrice, item))
	if price then
		local age = api.GetDataAge and Positive(pcall(api.GetDataAge, item))
		return price, age
	end
	-- The typical price over time: no age, as it doesn't come from one scan.
	return api.GetMarketPrice and Positive(pcall(api.GetMarketPrice, item))
end

local function FromAuctionator(itemID, link)
	local api = _G.Auctionator and Auctionator.API and Auctionator.API.v1
	if not api then
		return nil
	end
	local price
	if link and api.GetAuctionPriceByItemLink then
		price = Positive(pcall(api.GetAuctionPriceByItemLink, "Materialist", link))
	end
	if not price and api.GetAuctionPriceByItemID then
		price = Positive(pcall(api.GetAuctionPriceByItemID, "Materialist", itemID))
	end
	if not price then
		return nil
	end
	local age
	if api.GetAuctionAgeByItemID then
		local ok, days = pcall(api.GetAuctionAgeByItemID, "Materialist", itemID)
		if ok and type(days) == "number" and days >= 0 then
			age = days * 86400
		end
	end
	return price, age
end

local SOURCES = {
	own = { label = "Materialist's own check", name = "Materialist", get = Own },
	AuctionMaster = {
		label = "AuctionMaster",
		name = "AuctionMaster",
		get = FromAuctionMaster,
		installed = function()
			return _G.AuctionMaster ~= nil and AuctionMaster.API ~= nil
		end,
	},
	Auctionator = {
		label = "Auctionator",
		name = "Auctionator",
		get = FromAuctionator,
		installed = function()
			return _G.Auctionator ~= nil and Auctionator.API ~= nil and Auctionator.API.v1 ~= nil
		end,
	},
}
Materialist.AH_SOURCES = { "auto", "own", "AuctionMaster", "Auctionator" }

function Materialist.AHSourceLabel(choice)
	if choice == "auto" then
		return "Newest available"
	end
	local src = SOURCES[choice]
	if not src then
		return tostring(choice)
	end
	if src.installed and not src.installed() then
		return src.label .. " (not installed)"
	end
	return src.label
end

-- Price per item (0: none listed), its age in seconds (nil if not known) and
-- where it came from; nil when there's no price.
function Materialist.AHPrice(itemID, link)
	local key = Materialist.PriceKey(itemID, link)
	local choice = S().ahSource
	if choice ~= "auto" then
		local src = SOURCES[choice]
		local price, age = src and src.get(itemID, link, key)
		if price then
			return price, age, src.name
		end
		return nil
	end
	-- The newest price wins; one of unknown age only when no other has an age.
	local best, bestAge, bestName
	for _, choiceName in ipairs({ "own", "AuctionMaster", "Auctionator" }) do
		local src = SOURCES[choiceName]
		local price, age = src.get(itemID, link, key)
		if price and (not best or (age and (not bestAge or age < bestAge))) then
			best, bestAge, bestName = price, age, src.name
		end
	end
	return best, bestAge, bestName
end

-- For an item you could sell (status nil, "safe" or "unused"): what it
-- fetches at a vendor and on the AH, when the vendor pays more than the AH
-- does after its cut. nil otherwise. Quest items never: with no status, one
-- of those is for a quest you have now.
function Materialist.VendorVerdict(itemID, link, status)
	if not (itemID and MaterialistDB and S().markVendor) then
		return nil
	end
	if status ~= nil and not SELLABLE[status] then
		return nil
	elseif status == nil and Materialist.IsQuestItem(itemID) then
		return nil
	end
	local vendor = Materialist.VendorPrice(itemID)
	if vendor <= 0 then
		return nil
	end
	local ah, age, source = Materialist.AHPrice(itemID, link)
	if not ah or ah <= 0 then
		return nil
	end
	local net = math.floor(ah * (1 - AH_CUT))
	if vendor > net then
		return { vendor = vendor, ah = ah, net = net, age = age, source = source }
	end
end

-- The other way round, for any item: what it fetches on the AH after its
-- cut, when that's more than a vendor pays. nil when it isn't, or when
-- there's no AH price for it.
function Materialist.AHBeatsVendor(itemID, link)
	if not (itemID and MaterialistDB) then
		return nil
	end
	local ah, age, source = Materialist.AHPrice(itemID, link)
	if not ah or ah <= 0 then
		return nil
	end
	local vendor = Materialist.VendorPrice(itemID)
	local net = math.floor(ah * (1 - AH_CUT))
	if net > vendor then
		return { vendor = vendor, ah = ah, net = net, age = age, source = source }
	end
end

----------------------------------------------------------------------------
-- Reading search results, whoever searched
----------------------------------------------------------------------------
local refreshQueued = false
local function RefreshSoon()
	if refreshQueued then
		return
	end
	refreshQueued = true
	C_Timer.After(0.5, function()
		refreshQueued = false
		Materialist:RefreshAll()
	end)
end

local function Save(key, price)
	if key then
		House()[key] = { p = price and math.floor(price) or 0, at = time() }
		RefreshSoon()
	end
end

-- listings: { price = per item, count }, any order.
local function PriceOf(listings)
	table.sort(listings, function(a, b)
		return a.price < b.price
	end)
	local seen = 0
	for _, l in ipairs(listings) do
		seen = seen + l.count
		if seen >= DEPTH then
			return l.price
		end
	end
	local last = listings[#listings]
	return last and last.price
end

local job -- the check that's running, if any
local Answered -- defined with the check, below

local function OnCommodityResults(itemID)
	if not itemID then
		return
	end
	local listings = {}
	for i = 1, C_AuctionHouse.GetNumCommoditySearchResults(itemID) or 0 do
		local r = C_AuctionHouse.GetCommoditySearchResultInfo(itemID, i)
		if r and (r.unitPrice or 0) > 0 and (r.quantity or 0) > 0 then
			listings[#listings + 1] = { price = r.unitPrice, count = r.quantity }
		end
	end
	if #listings > 0 then
		Save(KeyFor(itemID), PriceOf(listings))
	elseif C_AuctionHouse.HasFullCommoditySearchResults and C_AuctionHouse.HasFullCommoditySearchResults(itemID) then
		Save(KeyFor(itemID), 0)
	else
		-- The game fires this with no results while it restarts a search;
		-- only a complete answer says nothing is listed.
		return
	end
	Answered(itemID)
end

-- Gear is searched across every item level at once; each result carries
-- the key of its own level.
local function OnItemResults(searched)
	if type(searched) ~= "table" or not searched.itemID then
		return
	end
	local groups = {}
	for i = 1, C_AuctionHouse.GetNumItemSearchResults(searched) or 0 do
		local r = C_AuctionHouse.GetItemSearchResultInfo(searched, i)
		local price = r and r.buyoutAmount
		if price and price > 0 then
			local k = r.itemKey or searched
			local key = KeyFor(k.itemID, k.itemLevel)
			if key then
				local group = groups[key] or {}
				groups[key] = group
				group[#group + 1] = { price = price, count = math.max(r.quantity or 1, 1) }
			end
		end
	end
	for key, group in pairs(groups) do
		Save(key, PriceOf(group))
	end
	local current = job and job.current
	local wanted = (current and current.itemID == searched.itemID) and current.key
		or KeyFor(searched.itemID, searched.itemLevel)
	if wanted and not groups[wanted] then
		if not (C_AuctionHouse.HasFullItemSearchResults and C_AuctionHouse.HasFullItemSearchResults(searched)) then
			return
		end
		Save(wanted, 0)
	end
	Answered(searched.itemID)
end

----------------------------------------------------------------------------
-- The check: one search per item in your bags you could sell
----------------------------------------------------------------------------
local lastID = 0

local function CanSell(location)
	if not (C_AuctionHouse.IsSellItemValid and location) then
		return true
	end
	local ok, valid = pcall(C_AuctionHouse.IsSellItemValid, location, false)
	return ok and valid
end

-- Each item once: unbound, worth something at a vendor, not one you're
-- keeping, and not checked in the last few minutes.
function Materialist.AHCheckItems()
	local items, seen = {}, {}
	local house, now = House(), time()
	local commodity = Enum.ItemCommodityStatus and Enum.ItemCommodityStatus.Commodity
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			local id = info and info.itemID
			if
				id
				and not info.isBound
				and not Materialist.IsHidden(id)
				and not KEEPING[Materialist.GetItemStatus(id) or ""]
				and Materialist.VendorPrice(id) > 0
			then
				local location = ItemLocation and ItemLocation:CreateFromBagAndSlot(bag, slot)
				local ahKey = location and CanSell(location) and C_AuctionHouse.GetItemKeyFromItem(location)
				local key = ahKey and KeyFor(id, ahKey.itemLevel)
				local entry = key and house[key]
				if key and not seen[key] and not (entry and now - entry.at < FRESH) then
					seen[key] = true
					items[#items + 1] = {
						itemID = id,
						link = info.hyperlink,
						bag = bag,
						slot = slot,
						key = key,
						ahKey = ahKey,
						gear = IsGear(id),
						commodity = C_AuctionHouse.GetItemCommodityStatus(location) == commodity,
					}
				end
			end
		end
	end
	return items
end

local function Finish(stopReason)
	local j = job
	job = nil
	if not j then
		return
	end
	if stopReason then
		Say(("stopped after %d of %d items: %s."):format(j.done, #j.items, stopReason))
	else
		local flagged = 0
		for _, it in ipairs(j.items) do
			if Materialist.VendorVerdict(it.itemID, it.link, (Materialist.GetItemStatus(it.itemID))) then
				flagged = flagged + 1
			end
		end
		Say(("checked %d item%s on the AH: %s for more at a vendor."):format(
			#j.items,
			#j.items == 1 and "" or "s",
			flagged == 0 and "none sell" or flagged == 1 and "1 sells" or (flagged .. " sell")
		))
	end
	Materialist:RefreshAll()
end

local SendNext

local function Later(delay, fn)
	local id = job.id
	C_Timer.After(delay, function()
		if job and job.id == id then
			fn()
		end
	end)
end

Answered = function(itemID)
	local j = job
	if not (j and j.current and j.current.itemID == itemID) then
		return
	end
	j.current = nil
	j.done = j.done + 1
	Materialist:RefreshListPanel()
	Later(PAUSE, SendNext)
end

local function CopyKey(key)
	local copy = {}
	for k, v in pairs(key) do
		copy[k] = v
	end
	return copy
end

SendNext = function()
	local j = job
	if not Materialist.IsAHOpen() then
		Finish("the auction house closed")
		return
	end
	local it = j.items[j.done + 1]
	if not it then
		Finish(nil)
		return
	end
	if C_AuctionHouse.IsThrottledMessageSystemReady and not C_AuctionHouse.IsThrottledMessageSystemReady() then
		Later(RETRY, SendNext)
		return
	end
	-- Sold, moved or gone since the list was made: skip it.
	local info = C_Container.GetContainerItemInfo(it.bag, it.slot)
	if not (info and info.itemID == it.itemID) then
		j.done = j.done + 1
		SendNext()
		return
	end
	j.current = it
	local order = Enum.AuctionHouseSortOrder
	local sorts = order and { { sortOrder = order.Buyout, reverseSort = false } } or {}
	if it.commodity then
		C_AuctionHouse.SendSearchQuery(it.ahKey, {}, false)
	elseif it.gear and C_AuctionHouse.SendSellSearchQuery then
		-- As the game's own sell form does: the server won't answer a gear
		-- search that names an item level, so it lists every level.
		local key = CopyKey(it.ahKey)
		key.itemLevel, key.itemSuffix = 0, 0
		C_AuctionHouse.SendSellSearchQuery(key, sorts, false)
	else
		C_AuctionHouse.SendSearchQuery(it.ahKey, sorts, false)
	end
	Later(ANSWER_TIMEOUT, function()
		if j.current == it then
			Answered(it.itemID)
		end
	end)
end

-- The window's Check AH prices button: starts a check, or stops one.
function Materialist:CheckAHPrices()
	if job then
		Finish("you stopped it")
		return
	end
	if not Materialist.IsAHOpen() then
		Say("open the auction house first.")
		return
	end
	if not (C_AuctionHouse and C_AuctionHouse.SendSearchQuery and ItemLocation) then
		Say("this game's auction house can't be searched by addons.")
		return
	end
	local items = Materialist.AHCheckItems()
	if #items == 0 then
		Say("nothing in your bags to check: everything you could sell was checked in the last 10 minutes.")
		return
	end
	lastID = lastID + 1
	job = { id = lastID, items = items, done = 0 }
	Materialist:RefreshListPanel()
	SendNext()
end

-- done, total while a check runs; nil otherwise.
function Materialist.AHCheckProgress()
	if job then
		return job.done, #job.items
	end
end

----------------------------------------------------------------------------
local frame = CreateFrame("Frame")
local EVENTS = {
	"PLAYER_LOGIN",
	"AUCTION_HOUSE_CLOSED",
	"COMMODITY_SEARCH_RESULTS_UPDATED",
	"ITEM_SEARCH_RESULTS_UPDATED",
}
for _, e in ipairs(EVENTS) do
	pcall(frame.RegisterEvent, frame, e)
end

function Materialist.OnAHEvent(event, arg)
	if event == "PLAYER_LOGIN" then
		Materialist.EnsureDB()
		Materialist.PrunePrices()
	elseif not MaterialistDB then
		return
	elseif event == "AUCTION_HOUSE_CLOSED" then
		if job then
			Finish("the auction house closed")
		end
	elseif event == "COMMODITY_SEARCH_RESULTS_UPDATED" then
		OnCommodityResults(arg)
	elseif event == "ITEM_SEARCH_RESULTS_UPDATED" then
		OnItemResults(arg)
	end
end

frame:SetScript("OnEvent", function(_, event, arg)
	Materialist.OnAHEvent(event, arg)
end)
