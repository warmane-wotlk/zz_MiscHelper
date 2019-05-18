local message = {
  ["enUS"] = "Greed or disentchant blue and green",
  ["koKR"] = "녹템이나 파템 마출 및 차비",
  ["deDE"] = "Gier/Entzaubern von gr\195\188nem/blauem Loot"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"autogreed",
		"START_LOOT_ROLL",
		function (id,...)
			if (not id) then
				return
			end
			local _, _, _, quality, bop, _, _, canDE = GetLootRollItemInfo(id)
			if(quality == 2 and not bop) then
				RollOnLoot(id, canDE and 3 or 2)
			--Added by Sunmudang
			elseif(quality == 2 and bop) then
				local link = GetLootRollItemLink(id)
				local _, _, _, _, itemId,_ = string.find(link, "^|%x+|Hitem:(%-?%d+):(%d+):(%d+):(%d+):(%d+):(%d+):(%-?%d+):(%-?%d+)")
				if ( itemid == 39152 ) then				-- 두꺼운 서리붕대
					RollOnLoot(id, 2)
				end
			--End by Sunmudang
			elseif(quality == 3 and bop) then
				RollOnLoot(id, canDE and 3 or 2)
			elseif(quality == 3 and not bop) then
				--Added by Sunmudang
				local link = GetLootRollItemLink(id)
				local _, _, _, _, itemId,_ = string.find(link, "^|%x+|Hitem:(%-?%d+):(%d+):(%d+):(%d+):(%d+):(%d+):(%-?%d+):(%-?%d+)")
				if ( itemid == 49908 ) then				-- primordial-saronite
					RollOnLoot(id, 1)
				else
				--End by Sunmudang
					RollOnLoot(id, 2)
				end
			end
		end,
	message[GetLocale()] or message["enUS"])
	if(mod) then mod:UnregisterEvent("PLAYER_LOGIN") end
end

if(IsAddOnLoaded("AddonLoader")==1) then
	modFunc()
else
	mod = CreateFrame("Frame")
	mod:RegisterEvent("PLAYER_LOGIN")
	mod:SetScript("OnEvent", modFunc)
end