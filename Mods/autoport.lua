local message = {
  ["enUS"] = "Autoaccept summons",
  ["koKR"] = "소환 자동 수락",
  ["deDE"] = "Port automatisch annehmen"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"autoport",
		"CONFIRM_SUMMON",
		function ()
			StaticPopup_Hide("CONFIRM_SUMMON")
			ConfirmSummon()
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
