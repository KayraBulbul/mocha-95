-- Mocha 95: square, thick window frames and accent title bars on floating windows.

local accent = "rgb(89b4fa)"
local idle = "rgb(6c7086)"
local ink = "rgb(1e1e2e)"
local frame = 3

hl.config({
  general = {
    border_size = frame,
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

-- Omarchy sets its title bars up after the theme loads, and adds the buttons
-- last, so the first button is the moment to restyle the bars: any later and
-- windows already open keep the height Omarchy gave them. The config is read
-- afresh each time, so this never outlives the theme.
local bars = hl.plugin and hl.plugin.hyprbars
if bars then
  local add_button = bars.add_button
  -- As much of the bar shows around the buttons as between them, even when the
  -- window's own frame is off; with it on, the two add up. The size is odd, as
  -- the icons are, or an icon lands a pixel off the middle.
  local button_size = 23
  local styled = false

  local function style()
    hl.config({
      plugin = {
        hyprbars = {
          bar_height = button_size + 2 * frame,
          bar_padding = frame,
          bar_button_padding = frame,
          bar_color = accent,
          bar_color_inactive = "rgb(9399b2)",
          col = { text = ink },
          bar_title_enabled = true,
          bar_text_align = "center",
          -- The font is drawn on a 16 pixel grid, so other sizes smear.
          bar_text_size = 16,
          bar_text_weight = "bold",
          -- A button has no face of its own, so its border fills it: dark
          -- squares under the light glyphs.
          button_border_size = 1,
          button_border_color = ink,
        },
      },
    })
    -- The app's icon would be scaled to 17 pixels, a smudge beside pixel type.
    -- An older plugin has no such option.
    if hl.get_config("plugin.hyprbars.bar_app_icon") ~= nil then
      hl.config({ plugin = { hyprbars = { bar_app_icon = false } } })
    end
  end

  bars.add_button = function(button)
    if not styled then
      styled = true
      style()
    end
    button.size = button_size
    add_button(button)
  end
end
