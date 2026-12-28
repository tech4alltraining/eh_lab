-- Reads the wave flags in _release.yml. Shared by drafts.lua and status.lua.
local M = {}

function M.read(root)
  local path = root .. "/_release.yml"
  local file = assert(io.open(path, "r"), "Cannot open " .. path)
  local flags = {}
  for line in file:lines() do
    local wave, value = line:match("^wave%-(%d+):%s*([%w_-]+)")
    if wave then
      if value ~= "published" and value ~= "upcoming" then
        error("_release.yml: wave-" .. wave .. " is '" .. value ..
              "'. Use 'published' or 'upcoming'.")
      end
      flags[wave] = value
    end
  end
  file:close()
  return flags
end

return M
