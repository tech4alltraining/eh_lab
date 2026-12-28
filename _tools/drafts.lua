-- Pre-render step: turns the wave flags in _release.yml into the list of
-- draft pages in _drafts.yml, which _quarto.yml includes.
local root = os.getenv("QUARTO_PROJECT_DIR") or "."
package.path = root .. "/_tools/?.lua;" .. package.path
local flags = require("release").read(root)

local drafts = {}
for _, dir in ipairs({ "experiments", "exams" }) do
  for _, name in ipairs(pandoc.system.list_directory(root .. "/" .. dir)) do
    if name:match("%.qmd$") then
      local page = dir .. "/" .. name
      local file = assert(io.open(root .. "/" .. page, "r"))
      local front = file:read("a"):match("^%-%-%-\r?\n(.-)\n%-%-%-") or ""
      file:close()
      local wave = ("\n" .. front):match("\nwave:%s*(%d+)")
      if not wave then error(page .. " has no 'wave: N' in its front matter") end
      if not flags[wave] then error(page .. ": wave-" .. wave .. " is not in _release.yml") end
      if flags[wave] == "upcoming" then drafts[#drafts + 1] = page end
    end
  end
end
table.sort(drafts)

local out = { "# Generated from _release.yml by _tools/drafts.lua. Do not edit.", "website:" }
if #drafts == 0 then
  out[#out + 1] = "  drafts: []"
else
  out[#out + 1] = "  drafts:"
  for _, page in ipairs(drafts) do out[#out + 1] = "    - " .. page end
end
local text = table.concat(out, "\n") .. "\n"

-- Write only when something changed, so `quarto preview` does not loop.
local path = root .. "/_drafts.yml"
local old = io.open(path, "r")
local current = old and old:read("a")
if old then old:close() end
if current ~= text then
  local file = assert(io.open(path, "w"))
  file:write(text)
  file:close()
end
print("Release flags: " .. #drafts .. " page(s) locked")
