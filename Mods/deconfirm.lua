local message = {
  ["enUS"] = "Autoaccept Disenchant",
  ["koKR"] = "마력추출 자동 수락",
  ["deDE"] = "Entzaubern best\195\164tigen"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"deconfirm",
		"CONFIRM_DISENCHANT_ROLL",
		function (id,type)
			GetLootRollItemInfo(id)
			GetLootRollItemInfo(id)
			ConfirmLootRoll(id,type)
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
