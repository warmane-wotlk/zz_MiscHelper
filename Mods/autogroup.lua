local message = {
  ["enUS"] = "Autoaccept invites",
  ["koKR"] = "초대 자동 수락",
  ["deDE"] = "Gruppeneinladungen annehmen"
}
local accepted = false
local mod
local function modFunc(self, event)
	if(event=="PARTY_MEMBERS_CHANGED") then
		if(accepted) then
			StaticPopup_Hide("PARTY_INVITE")
			mod:UnregisterEvent("PARTY_MEMBERS_CHANGED")
			accepted = false
		end
	else
		zzMiscHelper_Register(
			"autogroup",
			"PARTY_INVITE_REQUEST",
			function ()
				mod:RegisterEvent("PARTY_MEMBERS_CHANGED")
				AcceptGroup()
				accepted = true
			end,
    message[GetLocale()] or message["enUS"])
		if(mod) then mod:UnregisterEvent("PLAYER_LOGIN") end
  end
end

mod = CreateFrame("Frame")
mod:SetScript("OnEvent", modFunc)
if(IsAddOnLoaded("AddonLoader")==1) then
	modFunc()
else
	mod:RegisterEvent("PLAYER_LOGIN")
end