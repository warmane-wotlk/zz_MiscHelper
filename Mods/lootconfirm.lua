local message = {
  ["enUS"] = "Autoaccept LOOT",
  ["koKR"] = "전리품 획득 자동 수락",
  ["deDE"] = "W\195\188rfeln best\195\164tigen"
}
local mod
local function modFunc()
  zzMiscHelper_Register(
		"lootconfirm",
		"CONFIRM_LOOT_ROLL",
		function (id,rollType)
			StaticPopup_Hide("CONFIRM_LOOT_ROLL")
			ConfirmLootRoll(id,rollType)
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