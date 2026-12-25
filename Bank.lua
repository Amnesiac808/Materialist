-- At the bank: moves every stack with a chosen verdict into the bank, or out
-- of it into your bags, one stack at a time. Each move is the same as
-- right-clicking the stack with the bank open, so it works with any bag
-- addon.

local STEP = 0.15

local moving = false

local function Say(msg)
	print("|cff33ff99Materialist|r: " .. msg)
end

local function Plural(n, word)
	return ("%d %s%s"):format(n, word, n == 1 and "" or "s")
end

-- With any of these open, "using" a bag item would sell it, attach it or
-- trade it instead of banking it. IsVisible, not IsShown: a frame inside a
-- closed window can keep its own "shown" flag.
local function OtherWindowOpen()
	if Materialist.mailOpen or Materialist.merchantOpen then
		return true
	end
	for _, name in ipairs({ "MerchantFrame", "AuctionHouseFrame", "TradeFrame" }) do
		local f = _G[name]
		if f and f.IsVisible and f:IsVisible() then
			return true
		end
	end
	return false
end

-- Every unlocked stack on the "from" side that matches(itemID, status):
-- your bags for "put", the bank for "take".
function Materialist.BankStacks(direction, matches)
	local bags, bank = Materialist.Containers()
	local stacks = {}
	for _, bag in ipairs(direction == "put" and bags or bank) do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local info = C_Container.GetContainerItemInfo(bag, slot)
			if info and info.itemID and not info.isLocked then
				local status = Materialist.GetItemStatus(info.itemID)
				if status and matches(info.itemID, status) then
					stacks[#stacks + 1] = { bag = bag, slot = slot, itemID = info.itemID }
				end
			end
		end
	end
	return stacks
end

function Materialist:MoveStacks(direction, stacks)
	if moving or not stacks or #stacks == 0 then
		return
	end
	if InCombatLockdown() then
		Say("can't move items during combat.")
		return
	end
	if not Materialist.bankOpen then
		Say("open your bank first.")
		return
	end
	if OtherWindowOpen() then
		Say("close the other window (mail, vendor, trade) first.")
		return
	end

	local put = direction == "put"
	-- The game's own bank window names the bank it's showing as it does this.
	local bankType = put and Enum and Enum.BankType and Enum.BankType.Character or nil
	local where = put and "into the bank" or "into your bags"
	local i, moved, last = 0, 0, nil
	moving = true

	local function Finish(msg)
		moving = false
		Say(msg)
		Materialist:RefreshListPanel()
	end

	local function Step()
		-- Checked before every stack: with the bank gone, "using" a bag item
		-- would use it for real (eat it, equip it) instead of banking it.
		local why = InCombatLockdown() and "combat started"
			or not Materialist.bankOpen and "the bank closed"
			or OtherWindowOpen() and "another window (mail, vendor, trade) opened"
			or CursorHasItem() and "you picked up an item"
		if last then
			local info = C_Container.GetContainerItemInfo(last.bag, last.slot)
			local stayed = info and info.itemID == last.itemID and not info.isLocked
			if stayed and not why then
				-- Still sitting there, unlocked: there was no room for it.
				Finish(("moved %s %s, then stopped: %s full."):format(
					Plural(moved, "stack"),
					where,
					put and "the bank is" or "your bags are"
				))
				return
			elseif not stayed then
				moved = moved + 1
			end
			last = nil
		end
		if why then
			Finish(("stopped after %s: %s."):format(Plural(moved, "stack"), why))
			return
		end
		i = i + 1
		local stack = stacks[i]
		if not stack then
			Finish(("moved %s %s."):format(Plural(moved, "stack"), where))
			return
		end
		local info = C_Container.GetContainerItemInfo(stack.bag, stack.slot)
		if info and info.itemID == stack.itemID and not info.isLocked then
			C_Container.UseContainerItem(stack.bag, stack.slot, nil, bankType)
			last = stack
		end
		C_Timer.After(STEP, Step)
	end
	Step()
end

function Materialist.IsMoving()
	return moving
end
