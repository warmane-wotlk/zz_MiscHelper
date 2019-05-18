local message = {
  ["enUS"] = "Dont roll for Bronze Drake",
  ["enUS"] = "청동 비룡 주사위 굴림 포기",
  ["deDE"] = "Auf Bronze Drachen passen"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"passdragon",
		"START_LOOT_ROLL",
		function (id,...)
			if (not id) then
				return
			end
			local link = GetLootRollItemLink(id)
			local _, _, _, _, itemId,_ = string.find(link, "|?c?f?f?(%x*)|?H?([^:]*):?(%d+):?(%d*):?(%d*):?(%d*):?(%d*):?(%d*):?(%-?%d*):?(%-?%d*):?(%d*)|?h?%[?([^%[%]]*)%]?|?h?|?r?")

			if(itemId == 43951) then
				RollOnLoot(id, 0)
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