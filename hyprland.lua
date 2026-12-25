-- Mocha 95: square, thick window frames and accent title bars on floating windows.

local accent = "rgb(89b4fa)"
local idle = "rgb(6c7086)"
local ink = "rgb(1e1e2e)"

hl.config({
  general = {
    border_size = 3,
    col = {
      active_border = accent,
      inactive_border = idle,
    },
  },

  group = {
    col = {
      border_active = accent,
      border_inactive = idle,
    },
  },

  decoration = {
    rounding = 0,
  },
})

-- Omarchy sets its title bars up after the theme loads, so restyle them once
-- the whole config is in.
hl.on("config.reloaded", function()
  if not (hl.plugin and hl.plugin.hyprbars) then
    return
  end

  hl.config({
    plugin = {
      hyprbars = {
        bar_height = 24,
        bar_color = accent,
        bar_color_inactive = "rgb(9399b2)",
        col = { text = ink },
        bar_title_enabled = true,
        bar_text_align = "center",
        bar_text_weight = "bold",
        -- A button has no face of its own, so its border fills it: dark
        -- squares under the light glyphs.
        button_border_size = 1,
        button_border_color = ink,
      },
    },
  })
end)
