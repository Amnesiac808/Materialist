-- At a vendor: the Sell button on a list row sells every stack of that item
-- in your bags, one at a time, and Sell all does it for every sellable item
-- the list shows. Each sale is the same as right-clicking the stack with the
-- vendor open, and the vendor's Buyback tab can undo the last few. Bank
-- stacks stay where they are. Items the AH pays more for aren't sold, unless
-- the vendorGuard setting is off.

local STEP = 0.15
local BUYBACK = _G.BUYBACK_ITEMS_PER_PAGE or 12 -- sales the Buyback tab keeps

local queue, queued = {}, {} -- stacks waiting to be sold; "bag:slot" -> true
local selling = false
local soldStacks, soldCopper = 0, 0

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

-- Whether you're talking to a vendor right now. MERCHANT_SHOW alone isn't
-- enough: with the vendor gone, "using" a stack would eat it, open it or
-- equip it instead of selling it, so the window has to be open too.
function Materialist.AtVendor()
	if not Materialist.merchantOpen then
		return false
	end
	local frame = _G.MerchantFrame
	if frame and frame.IsShown and frame:IsShown() then
		return true
	end
	local pim = C_PlayerInteractionManager
	local merchant = Enum and Enum.PlayerInteractionType and Enum.PlayerInteractionType.Merchant
	if pim and pim.IsInteractingWithNpcOfType and merchant then
		local ok, yes = pcall(pim.IsInteractingWithNpcOfType, merchant)
		return ok and yes and true or false
	end
	return frame == nil
end

function Materialist.IsSelling()
	return selling
end

-- With the vendorGuard setting on, an item the AH pays more for (after its
-- cut) isn't sold here: it gets no Sell button and Sell all leaves it.
-- Returns the prices that say so, or nil.
function Materialist.SellBlocked(itemID, link)
	if not (MaterialistDB and MaterialistDB.settings.vendorGuard) then
		return nil
	end
	return Materialist.AHBeatsVendor(itemID, link)
end

-- The unlocked stacks of an item in your bags, with what a vendor pays for
-- them all.
function Materialist.SellStacks(itemID)
	local stacks, count = {}, 0
	for _, bag in ipairs((Materialist.Containers())) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID == itemID and not info.isLocked and not info.hasNoValue then
				stacks[#stacks + 1] = { bag = bag, slot = slot, itemID = itemID }
				count = count + (info.stackCount or 1)
			end
		end
	end
	return stacks, count, count * Materialist.VendorPrice(itemID)
end

local function Finish(stopped)
	selling = false
	wipe(queue)
	wipe(queued)
	if stopped then
		Say(("stopped after %d stack%s: the vendor closed."):format(soldStacks, soldStacks == 1 and "" or "s"))
	elseif soldStacks > 0 then
		Say(("sold %d stack%s for %s."):format(soldStacks, soldStacks == 1 and "" or "s", Materialist.CoinText(soldCopper)))
	end
	soldStacks, soldCopper = 0, 0
	Materialist:RefreshListPanel()
end

local function Step()
	local stack = table.remove(queue, 1)
	if not stack then
		Finish(false)
		return
	end
	queued[stack.bag .. ":" .. stack.slot] = nil
	-- Checked before every stack, for the reason AtVendor gives.
	if not Materialist.AtVendor() or CursorHasItem() then
		Finish(true)
		return
	end
	local info = C_Container.GetContainerItemInfo(stack.bag, stack.slot)
	if info and info.itemID == stack.itemID and not info.isLocked then
		C_Container.UseContainerItem(stack.bag, stack.slot)
		soldStacks = soldStacks + 1
		soldCopper = soldCopper + (info.stackCount or 1) * Materialist.VendorPrice(stack.itemID)
	end
	C_Timer.After(STEP, Step)
end

-- Clicking more rows while it's selling adds them to the end.
function Materialist:SellItem(itemID)
	if not Materialist.AtVendor() then
		Say("talk to a vendor first.")
		return
	end
	if Materialist.SellBlocked(itemID) then
		local name = C_Item and C_Item.GetItemNameByID and C_Item.GetItemNameByID(itemID)
		Say(("the auction house pays more for %s, so it wasn't sold."):format(name or ("item " .. itemID)))
		return
	end
	for _, stack in ipairs((Materialist.SellStacks(itemID))) do
		local key = stack.bag .. ":" .. stack.slot
		if not queued[key] then
			queued[key] = true
			queue[#queue + 1] = stack
		end
	end
	if not selling and #queue > 0 then
		selling = true
		Step()
	end
end

-- How many stacks selling all of these items comes to, and for how much.
function Materialist.SellAllSummary(itemIDs)
	local stacks, copper = 0, 0
	for _, itemID in ipairs(itemIDs) do
		local list, _, value = Materialist.SellStacks(itemID)
		stacks = stacks + #list
		copper = copper + value
	end
	return stacks, copper
end

local function SellEach(itemIDs)
	if not Materialist.AtVendor() then
		Say("talk to a vendor first.")
		return
	end
	for _, itemID in ipairs(itemIDs) do
		Materialist:SellItem(itemID)
	end
end

-- Sell all. More stacks than the Buyback tab keeps asks first, since the
-- rest couldn't be bought back.
function Materialist:SellAll(itemIDs)
	if not Materialist.AtVendor() then
		Say("talk to a vendor first.")
		return
	end
	local stacks, copper = Materialist.SellAllSummary(itemIDs)
	if stacks == 0 then
		return
	end
	if stacks <= BUYBACK or not (StaticPopupDialogs and StaticPopup_Show) then
		SellEach(itemIDs)
		return
	end
	StaticPopupDialogs.MATERIALIST_SELL_ALL = StaticPopupDialogs.MATERIALIST_SELL_ALL
		or {
			text = "%s",
			button1 = "Sell",
			button2 = _G.CANCEL or "Cancel",
			OnAccept = function(_, data)
				SellEach(data)
			end,
			timeout = 0,
			whileDead = false,
			hideOnEscape = true,
			preferredIndex = 3,
		}
	local text = ("Sell %d stacks of %d item%s for %s?\n\nThe vendor's Buyback tab only keeps your last %d."):format(
		stacks,
		#itemIDs,
		#itemIDs == 1 and "" or "s",
		Materialist.CoinText(copper),
		BUYBACK
	)
	StaticPopup_Show("MATERIALIST_SELL_ALL", text, nil, itemIDs)
end
