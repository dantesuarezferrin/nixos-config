{ config, pkgs, ... }:
{
    xdg.configFile."niri/config.kdl".text = ''
        
        spawn-at-startup "waybar"
        spawn-at-startup "swaybg" "-i" "/home/dante/Pictures/Wallpapers/wallpaper.jpg" "-m" "fill"

        input {
            keyboard {
                xkb {
                    layout "latam"
                }
            }
            touchpad {
                tap
                natural-scroll
                dwt
            }
            focus-follows-mouse max-scroll-amount="0%"
        }
        
        output "eDP-1" {
            scale 1.0
        }
        
        layout {
            gaps 8
            center-focused-column "never"

            preset-column-widths {
                proportion 0.5
                proportion 0.75
                proportion 1.0
            }

            default-column-width { proportion 0.75; }

            focus-ring {
                width 2
                active-color "#9e2a3b"
                inactive-color "#323238"
            }

            border {
                off
            }
        }

        prefer-no-csd

        screenshot-path "~/Pictures/Screenshots/Screenshot from %Y-%m-%d %H-%M-%S.png"

        binds {
            Mod+Return { spawn "wezterm"; }
            Mod+Q { close-window; }

            Mod+H     { focus-column-left; }
            Mod+L     { focus-column-right; }
            Mod+J     { focus-window-down; }
            Mod+K     { focus-window-up; }
            
            Mod+Left  { focus-column-left; }
            Mod+Right { focus-column-right; }
            Mod+Down  { focus-window-down; }
            Mod+Up    { focus-window-up; }

            Mod+Ctrl+H  { move-column-left; } 
            Mod+Ctrl+L  { move-column-right; }
            Mod+Ctrl+J  { move-window-down; } 
            Mod+Ctrl+K  { move-window-up; } 
        
            
            Mod+R { switch-preset-column-width; }
            Mod+F { maximize-column; }
            Mod+Shift+F { fullscreen-window; }
            Mod+Minus { set-column-width "-10%"; }
            Mod+Equal { set-column-width "+10%"; }

            
            Mod+1 { focus-workspace 1; }
            Mod+2 { focus-workspace 2; }
            Mod+3 { focus-workspace 3; }
            Mod+4 { focus-workspace 4; }
            Mod+5 { focus-workspace 5; }
            Mod+6 { focus-workspace 6; }
            Mod+7 { focus-workspace 7; }
            Mod+8 { focus-workspace 8; }
            Mod+9 { focus-workspace 9; }

            Mod+Shift+1 { move-column-to-workspace 1; }
            Mod+Shift+2 { move-column-to-workspace 2; }
            Mod+Shift+3 { move-column-to-workspace 3; }
            Mod+Shift+4 { move-column-to-workspace 4; }
            Mod+Shift+5 { move-column-to-workspace 5; }
            Mod+Shift+6 { move-column-to-workspace 6; }
            Mod+Shift+7 { move-column-to-workspace 7; }
            Mod+Shift+8 { move-column-to-workspace 8; }
            Mod+Shift+9 { move-column-to-workspace 9; }
            
            
            Print { screenshot; }
            Mod+S { screenshot; }
            Mod+Shift+E { quit; }

            Mod+D { spawn "fuzzel"; }
            Mod+Space { spawn "fuzzel"; }
            Mod+W { spawn "helium"; }

            XF86MonBrightnessUp     allow-when-locked=true { spawn "brightnessctl" "set" "+5%"; }
            XF86MonBrightnessDown   allow-when-locked=true { spawn "brightnessctl" "set" "5%-"; }
            XF86AudioRaiseVolume    allow-when-locked=true { spawn "pamixer" "-i" "5"; }
            XF86AudioLowerVolume    allow-when-locked=true { spawn "pamixer" "-d" "5"; }
            XF86AudioMute           allow-when-locked=true { spawn "pamixer" "-t"; }

        }
    '';
}
