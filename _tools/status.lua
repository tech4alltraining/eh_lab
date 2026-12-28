-- Shortcodes:
--   {{< status 2 >}}          badge for wave 2, from _release.yml
--   {{< status published >}}  the badge itself, for legends (also: upcoming)
--   {{< status exam >}}       fixed "Exam Checkpoint" badge
--   {{< status open-ended >}} fixed "Open-Ended" badge
--   {{< expcard >}}           summary card, from the page's front matter
local root = quarto.project.directory
package.path = root .. "/_tools/?.lua;" .. package.path
local flags = require("release").read(root)

local function badge(label, class)
  return pandoc.Span({ pandoc.Str(label) }, pandoc.Attr("", { "status", class }))
end

local function status(key)
  if key == "exam" then return badge("Exam Checkpoint", "status-exam") end
  if key == "open-ended" then return badge("Open-Ended", "status-open") end
  local value = flags[key] or key  -- a wave number, or the word itself
  if value == "published" then return badge("Published", "status-published") end
  if value == "upcoming" then return badge("Upcoming", "status-upcoming") end
  error("status shortcode: unknown wave '" .. key .. "'")
end

return {
  ["status"] = function(args)
    return status(pandoc.utils.stringify(args[1]))
  end,
  ["expcard"] = function(_, _, meta)
    local function get(key)
      return pandoc.utils.stringify(assert(meta[key], "expcard: front matter needs " .. key))
    end
    local wave = get("wave")
    local line = pandoc.Inlines({
      status(wave), pandoc.Space(),
      pandoc.Strong("Wave " .. wave .. " (CO" .. wave .. ")"),
      pandoc.Str(" · " .. get("periods") .. " periods"),
    })
    return pandoc.Div({ pandoc.Para(line) }, pandoc.Attr("", { "expcard" }))
  end,
}
