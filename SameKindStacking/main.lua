-- Puts the setting "max_stack" (3 to 6) into patches/stacking.json.
-- The ModKit runs this file before it reads the patches, so it takes effect at the same game start.
local FILE = DCT.mod.dir .. "/patches/stacking.json"
local LIMIT = '("replace": "83 F8 0)(%d)(")'  -- the only patch that replaces "cmp eax, 3"

local n = tonumber(DCT.config({ max_stack = 3 }).max_stack) or 3
n = math.floor(math.max(3, math.min(6, n)))

-- Steam owns the files of a Workshop item, and changing them would void the player's approval.
if DCT.mod.workshop_id then return end

local f = io.open(FILE, "rb")
local text = f and f:read("a")
if f then f:close() end

local new, hits = (text or ""):gsub(LIMIT, "%1" .. n .. "%3")
if hits ~= 1 then
  DCT.warn("patches/stacking.json was changed or is missing, the setting 'Parts per stack' has no effect")
elseif new ~= text then
  local out, e = io.open(FILE, "wb")
  if out then out:write(new); out:close()
  else DCT.warn("could not save the setting 'Parts per stack': %s", tostring(e)) end
end
