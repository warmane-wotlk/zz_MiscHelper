local message = {
  ["enUS"] = "Test - Open Mailbox",
  ["deDE"] = "Test Oeffne Briefkasten"
}
local mod
local function modFunc()
	zzMiscHelper_Register(
		"test",
		"MAIL_SHOW",
		function ()
			print("MAIL SHOW")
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