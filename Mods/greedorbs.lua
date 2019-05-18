local message = {
  ["enUS"] = "Autogreed Runed Orb",
  ["koKR"] = "얼어붙은 보주 차비",
  ["deDE"] = "Gier f\195\188r runenbeschriebene Kugeln"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"greedorbs",
		"START_LOOT_ROLL",
		function (id,...)
			if (not id) then
				return
			end
			local link = GetLootRollItemLink(id)
			local _, _, _, _, itemId,_ = string.find(link, "|?c?f?f?(%x*)|?H?([^:]*):?(%d+):?(%d*):?(%d*):?(%d*):?(%d*):?(%d*):?(%-?%d*):?(%-?%d*):?(%d*)|?h?%[?([^%[%]]*)%]?|?h?|?r?")

			if(itemId == 45087) then
				RollOnLoot(id, 2)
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