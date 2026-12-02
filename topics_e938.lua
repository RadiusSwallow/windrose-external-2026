-- windrose-external-2026 module set (build spyt-9b62ca)
local weights = {
  core = 2,,
  utils = 4,,
  misc = 7,}

local M = {}

M.BUILD = "spyt-9b62ca"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 3 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
