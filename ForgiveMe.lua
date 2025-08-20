local WoFID = "23027"
local WoFslot = nil

local function GetInventoryItemIdString(slot)
	local idString = ""
	local itemLink = GetInventoryItemLink("player",slot)
	if itemLink then --slot not empty
		_,_,idString = string.find(itemLink,"Hitem:(%d+):")
	end
	return idString
end

local function FindWarmth()
	for i=13,14 do --check trinket slots
		if GetInventoryItemIdString(i) == WoFID then
			WoFslot = i
			break
		end
	end
end

function ForgiveMe(missingMana)
	if type(missingMana) ~= "number" then
		DEFAULT_CHAT_FRAME:AddMessage("|cFFBB99DDForgiveMe:|r Mana threshold (missing mana from your total) needs to be specified as a number - example ForgiveMe(1500).")
		return
	end
	
	if WoFslot then -- verfiy slot
		if GetInventoryItemIdString(WoFslot) ~= WoFID then
			WoFslot = nil
			FindWarmth()
		end
	else
		FindWarmth()
	end
	
	if WoFslot then
		if GetInventoryItemCooldown("player",WoFslot) == 0 and UnitMana("Player") + missingMana < UnitManaMax("player") then
			UseInventoryItem(WoFslot)
		end
	end
end


