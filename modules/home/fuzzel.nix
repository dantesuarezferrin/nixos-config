{ config, pkgs, ... }:
{
  programs.fuzzel = {
    enable = true;
    settings = {
      main = {
        font = "JetBrainsMono Nerd Font:size=11";
        terminal = "wezterm start --";
        prompt = "Run: ";
        width = 40;
        lines = 10;
        horizontal-pad = 16;
        veritcal-pad = 12;
      };
      colors = {
        background = "141416ee";
        text = "e4e4e8ff";
        match = "c93b4bff";
        selection = "9e2a3bff";
        selection-text = "e4e4e8ff";
        border = "9e2a3bff";
      };
      border = {
        width = 2;
        radius = 4;
      };
    };
  };
}
