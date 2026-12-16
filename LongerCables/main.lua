-- Puts the setting "max_length" (metres) into tweaks/cables.json and applies it.
-- The ModKit reads tweaks/*.json before this file runs, so the value is also set here with DCT.tweak:
-- that way it counts from this game start, and Ctrl+F7 later reads the rewritten file.
local FILE = DCT.mod.dir .. "/tweaks/cables.json"
local VALUE = '("MaxCableLength"%s*:%s*)(%d+)'
local TARGET = "asset:/Game/DCT/Data/DA_DCT_HardwareCatalog.DA_DCT_HardwareCatalog"

local m = tonumber(DCT.config({ max_length = 50 }).max_length) or 50
m = math.floor(math.max(20, math.min(100, m)) + 0.5)
local cm = m * 100

local f = io.open(FILE, "rb")
local text = f and f:read("a")
if f then f:close() end

local new, hits = (text or ""):gsub(VALUE, "%1" .. cm)
if hits ~= 1 then
  DCT.warn("tweaks/cables.json was changed or is missing, Ctrl+F7 may reset the cable length")
elseif new ~= text then
  local out, e = io.open(FILE, "wb")
  if out then out:write(new); out:close()
  else DCT.warn("could not save the cable length: %s", tostring(e)) end
end

DCT.tweak({ target = TARGET, set = { MaxCableLength = cm } })
DCT.log("max cable length %d m", m)
