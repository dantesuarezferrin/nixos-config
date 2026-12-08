{ ... }: {
  programs.wezterm = {
    enable = true;
    extraConfig = ''
      local wezterm = require 'wezterm'
      local config = {}

      if wezterm.config_builder then
        config = wezterm.config_builder()
      end

      config.font = wezterm.font('JetBrainsMono Nerd Font')
      config.font_size = 11.0
      config.enable_tab_bar = false
      config.window_padding = {
        left = 8,
        right = 8,
        top = 8,
        bottom = 8,
      }

      config.colors = {
        foreground = '#e4e4e8',
        background = '#141416',

        cursor_bg = '#c93b4b',
        cursor_fg = '#141416',
        cursor_border = '#c93b4b',

        selection_fg = '#e4e4e8',
        selection_bg = '#5e1923',

        scrollbar_thumb = '#323238',
        split = '#323238',

        ansi = {
          '#141416',
          '#c93b4b',
          '#7a8c6e',
          '#c8963e',
          '#6b7b8c',
          '#9e2a3b',
          '#7c8d93',
          '#b8b8c2',
        },

        brights = {
          '#3e3e46',
          '#e04858',
          '#8fa382',
          '#dfa94b',
          '#8396ab',
          '#b83246',
          '#92a5ac',
          '#e4e4e8',
        },
      }

      config.default_prog = { 'tmux', 'new-session', '-A', '-s', 'main' }

      return config
    '';
  };
}
