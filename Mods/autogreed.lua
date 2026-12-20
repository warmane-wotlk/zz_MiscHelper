-- test link format
-- |cff1eff00|Hitem:39152:0:0:0:0:0:0:0:80|h[처방전: 두꺼운 서리매듭 붕대]|h|r
--
local message = {
  ["enUS"] = "Greed or disentchant blue and green",
  ["koKR"] = "녹템이나 파템 마출 및 차비",
  ["deDE"] = "Gier/Entzaubern von gr\195\188nem/blauem Loot"
}
-- 입찰(주사위) 대상 아이템 ID 변수
local PRIMORDIAL_SARONITE_ID = "49908" -- 태고의 사로나이트 (Primordial Saronite)
local FROST_ORB_ID = "43102"           -- 얼어붙은 보주 (Frozen Orb)
local CRUSADER_ORB_ID = "47242"        -- 성전사의 보주 (Crusader Orb)

local mod
local function modFunc()
	zzMiscHelper_Register(
		"autogreed",
		"START_LOOT_ROLL",
		function(id, ...)
			if (not id) then
				return
			end
			local _, _, _, quality, bop, canNeed, _, canDE = GetLootRollItemInfo(id)
			if quality == 2 then
				RollOnLoot(id, canDE and 3 or 2)
			elseif quality == 3 and bop then
				RollOnLoot(id, canDE and 3 or 2)
			elseif (quality == 3 and not bop) then
				local link = GetLootRollItemLink(id)
				local _, _, _, _, itemId, _ = string.find(link, "|?c?f?f?(%x*)|?H?([^:]*):?(%d+):?(%d*):?(%d*):?(%d*):?(%d*):?(%d*):?(%-?%d*):?(%-?%d*):?(%d*)|?h?%[?([^%[%]]*)%]?|?h?|?r?")
				if itemId == PRIMORDIAL_SARONITE_ID or itemId == FROST_ORB_ID or itemId == CRUSADER_ORB_ID then
					RollOnLoot(id, canNeed and 1 or 2)
				else
					RollOnLoot(id, canDE and 3 or 2)
				end
			end
		end,
		message[GetLocale()] or message["enUS"]
	)
	if (mod) then
		mod:UnregisterEvent("PLAYER_LOGIN")
	end
end

if (IsAddOnLoaded("AddonLoader") == 1) then
	modFunc()
else
	mod = CreateFrame("Frame")
	mod:RegisterEvent("PLAYER_LOGIN")
	mod:SetScript("OnEvent", modFunc)
end

if(IsAddOnLoaded("AddonLoader")==1) then
	modFunc()
else
	mod = CreateFrame("Frame")
	mod:RegisterEvent("PLAYER_LOGIN")
	mod:SetScript("OnEvent", modFunc)
end