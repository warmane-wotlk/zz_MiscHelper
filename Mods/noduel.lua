local message = {
  ["enUS"] = "Reject duels",
  ["koKR"] = "결투 거절",
  ["deDE"] = "Duelle ablehnen"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"noduel",
		"DUEL_REQUESTED",
		function ()
			StaticPopup_Hide("DUEL_REQUESTED")
			CancelDuel()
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