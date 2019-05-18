local name, table = ...
if(name) then
  table.noDefault = true
  table.ldbtype = 'launcher'
  table.ConsoleColor = 'ffff00'
  table.version = GetAddOnMetadata(name,"Version") or '0.0'
  table.author = GetAddOnMetadata(name,"Author") or '<Nobody>'
  table.appinfo = GetAddOnMetadata(name,"Notes-"..GetLocale()) or GetAddOnMetadata(name,"Notes") or '<No Info>'
  table.title = GetAddOnMetadata(name,"Title-"..GetLocale()) or GetAddOnMetadata(name,"Title") or name
  table.iconPath = "Interface\\AddOns\\"..name.."\\icon2.tga"
	table.skipAceTimer = true
end