-- Pull in the wezterm API
local wezterm = require 'wezterm'
-- local tabs =require "tabs"
-- This table will hold the configuration.
local config = {}

-- In newer versions of wezterm, use the config_builder which will
-- help provide clearer error messages
if wezterm.config_builder then
  config = wezterm.config_builder()
end

-- This is where you actually apply your config choices

-- For example, changing the color scheme:
-- config.color_scheme = 'Mashup Colors (terminal.sexy)'
--config.color_scheme = 'Material Darker (base16)'
config.color_scheme = 'Aura (Gogh)'
--config.color_scheme = 'Ashes (dark) (terminal.sexy)'
config.enable_scroll_bar = true
config.hide_tab_bar_if_only_one_tab =true
config.window_background_opacity=0.01
config.default_prog = { '/usr/bin/fish', '-l' }
--config.font = wezterm.font 'JetBrainsMono Nerd Font'
config.font = wezterm.font 'Maple Mono NF'
config.disable_default_key_bindings = false
config.exit_behavior = 'Hold'
config.exit_behavior_messaging = "Terse"
config.keys = {
  -- Turn off the default CMD-m Hide action, allowing CMD-m to
  -- be potentially recognized and handled by the tab
  -- {
  --   key = 'c',
  --   mods = 'SUPER',
  --   action = wezterm.action.DisableDefaultAssignment,
  -- },
  -- {
  --   key = 'v',
  --   mods = 'SUPER',
  --   action = wezterm.action.DisableDefaultAssignment,
  -- },
  { key = 'v', mods = 'CTRL', action = wezterm.action.PasteFrom 'Clipboard' },

  { key = 'V', mods = 'CTRL|SHIFT', action = wezterm.action.PasteFrom 'Clipboard' },

  { key = 'c', mods = 'CTRL|SHIFT', action = wezterm.action.CopyTo 'Clipboard' },

  { key = '=', mods = 'CTRL', action = wezterm.action.IncreaseFontSize },

  { key = '-', mods = 'CTRL', action = wezterm.action.DecreaseFontSize },

  { key = 'PageUp', mods = 'SHIFT', action = wezterm.action.ScrollByPage(-1) },

  { key = 'PageDown', mods = 'SHIFT', action = wezterm.action.ScrollByPage(1) },
  { key = 'c', mods = 'ALT', action = wezterm.action.CloseCurrentTab{ confirm = false } },
  { key = 'q', mods = 'ALT', action = wezterm.action.SpawnTab 'CurrentPaneDomain' },
  { key = '1', mods = 'ALT', action = wezterm.action.ActivateTab(0) },
  { key = '2', mods = 'ALT', action = wezterm.action.ActivateTab(1) },
  { key = '3', mods = 'ALT', action = wezterm.action.ActivateTab(2) },
  { key = '4', mods = 'ALT', action = wezterm.action.ActivateTab(3) },
  { key = '5', mods = 'ALT', action = wezterm.action.ActivateTab(4) },
  { key = '6', mods = 'ALT', action = wezterm.action.ActivateTab(5) },
  { key = '6', mods = 'ALT', action = wezterm.action.ActivateTab(6) },
  { key = '7', mods = 'ALT', action = wezterm.action.ActivateTab(6) },
  { key = '8', mods = 'ALT', action = wezterm.action.ActivateTab(7) },
  { key = '9', mods = 'ALT', action = wezterm.action.ActivateTab(8) },
  { key = '9', mods = 'ALT', action = wezterm.action.ActivateTab(9) },
  { key = 'c', mods = 'SUPER', action =wezterm.action.DisableDefaultAssignment},
  { key = 'C', mods = 'SUPER', action =wezterm.action.DisableDefaultAssignment},
  
}
config.use_fancy_tab_bar = false
config.enable_wayland= true
config.scrollback_lines = 50000
config.enable_tab_bar =true

-- config.text_background_opacity = 1.0
-- config.tab_max_width =32
-- and finally, return the configuration to wezterm



config.colors = {
  tab_bar = {

    background = 'rgba(0,0,0,0)',
   
    active_tab = {
      -- The color of the background area for the tab
      bg_color = 'rgba(0,0,0,0)',
      -- The color of the text for the tab
      fg_color = 'rgba(0,0,0,0)',

      
      intensity = 'Normal',

   
      underline = 'None',

     
      italic = false,

     
      strikethrough = false,
     
      },


  
    inactive_tab = {
      bg_color = 'rgba(0,0,0,0)',
      fg_color = '#ffffff',


    },


    inactive_tab_hover = {
      bg_color = 'rgba(0,0,0,0)',
      fg_color = '#808080',
      italic = false,

    
    },

    
    new_tab = {
      bg_color = 'rgba(0,0,0,0)',
      fg_color = '#808080',


    },


    new_tab_hover = {
      bg_color = 'rgba(0,0,0,0)',
      fg_color = '#909090',
      italic = false,
    },
  }
}


config.tab_max_width = 32
--config.min_scroll_bar_height = "1cell"
local tab_colors = {
  "Navy", "Red", "Green", "Olive", "Maroon", "Purple", "Teal", "Lime", "Yellow", "Blue", "Fuchsia", "Aqua"
}
local tab_bg = "rgba(22,22,22,0.8)"
-- config.window_padding = {
--   left = '4.5cell',
--   right = '4.0cell',
--   top = '2.2cell',
--   bottom = '2.0cell',
-- },
wezterm.on(
  'format-tab-title',
  function(tab)
    if tab.is_active then
      local accent = tab_colors[(tab.tab_index % #tab_colors) + 1]
      return wezterm.format({
        --{ Background = { Color = tab_bg } },
        { Foreground = { AnsiColor = accent } },
        { Text = ' ' .. wezterm.nerdfonts.ple_left_half_circle_thick },
        { Background = { AnsiColor = accent } },
        { Foreground = { Color = tab_bg } },
        { Text = tostring(tab.tab_index) },
        { Background = { Color = tab_bg } },
        { Foreground = { AnsiColor = accent } },
        { Text = wezterm.nerdfonts.ple_right_half_circle_thick },
      })
    else
      return ' ' .. tab.tab_index
    end
  end
)
config.window_padding = {
    left = 0,
    right = 0,
    top = 0,
    bottom = 0,
}
return config
