-- windrose-external-2026 module set (build spyt-9b62ca)
local weights = {
  core = 9,,
  utils = 9,,
  misc = 8,}

local M = {}

M.BUILD = "spyt-9b62ca"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 6 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
