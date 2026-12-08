{ ... }: {
  programs.tmux = {
    enable = true;
    keyMode = "vi";
    mouse = true;
    baseIndex = 1;
    escapeTime = 0;
    terminal = "tmux-256color";
    extraConfig = ''
      set -ag terminal-overrides ",xterm-256color:RGB"

      set -g status-position top
      set -g status-style "bg=#141416,fg=#e4e4e8"
      set -g status-left "#[bg=#9e2a3b,fg=#e4e4e8,bold] #S #[default] "
      set -g status-right "#[fg=#8e8e98]%a %d %b  %H:%M "

      setw -g window-status-style "bg=#141416,fg=#8e8e98"
      setw -g window-status-format " #I:#W "
      setw -g window-status-current-style "bg=#1e1e22,fg=#e4e4e8,bold"
      setw -g window-status-current-format " #I:#W "

      set -g pane-border-style "fg=#323238"
      set -g pane-active-border-style "fg=#9e2a3b"
      set -g message-style "bg=#1e1e22,fg=#e4e4e8"
    '';
  };
}
