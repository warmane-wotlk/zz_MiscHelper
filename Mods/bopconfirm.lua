local message = {
  ["enUS"] = "Autoaccept BOP",
  ["koKR"] = "획득시 귀속 자동 수락",
  ["deDE"] = "BOP automatisch best\195\164tigen"
}
local mod
local function modFunc()
  zzMiscHelper_Register(
		"bopconfirm",
		"LOOT_BIND_CONFIRM",
		function (id)
			StaticPopup_Hide("LOOT_BIND")
			ConfirmLootSlot(id)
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