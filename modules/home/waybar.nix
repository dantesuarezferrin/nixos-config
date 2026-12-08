{ config, pkgs, ... }:
{
  programs.waybar = {
    enable = true;
    settings = {
      mainBar = {
        layer = "top";
        position = "top";
        height = 28;
        spacing = 8;

        modules-left = [ "niri/workspaces" "niri/window" ];
        modules-center = [ "clock" ];
        modules-right = [ "pulseaudio" "network" "battery" ];

        "niri/workspaces" = {
          format = "{index}";
        };

        "niri/window" = {
          max-length = 50;
          separate-outputs = true;
        };

        clock = {
          format = "{:%a %d %b  %H:%M}";
        };

        pulseaudio = {
          format = "VOL {volume}%";
          format-muted = "MUTED";
          on-click = "pamixer -t";
        };

        network = {
          format-wifi = "WIFI {essid} ({signalStrebgth}%)";
          format-ethernet = "ETH {ifname}";
          format-disconnected = "OFFLINE";
        };

        battery = {
          states = {
            warning = 30;
            critical = 15;
          };
          format = "BAT {capacity}%";
          format-charging = "CHG {capacity}%";
        };
      };
    };

    style = ''
      * {
        font-family: "JetBrainsMono Nerd Font", monospace;
        font-size: 12px;
        border: none;
        border-radius: 0;
      }
      
      window#waybar {
        background-color: #141416;
        color: #e4e4e8;
        border-bottom: 1px solid #323238;
      }

      #workspaces button {
        padding: 0 8px;
        color: #8e8e98;
      }

      #workspaces button.active {
        background-color: #9e2a3b;
        color: #e4e4e8;
        font-weight: bold;
      }

      #clock, #pulseaudio, #network, #battery, #window {
        padding: 0 8px;
      }

      #battery.warning { color: #d9822b; }
      #battery.critical { color: #c93b4b; }
    '';
  };
}
