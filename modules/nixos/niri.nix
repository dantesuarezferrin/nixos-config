{ config, pkgs, inputs, ... }:
{
    imports = [ inputs.niri.nixosModules.niri ];
    
    programs.niri.enable = true;

    services.greetd = {
        enable = true;
        settings.default_session = {
            command = "${pkgs.tuigreet}/bin/tuigreet --time --cmd niri-session";
            user = "greeter";
        };
    };

    xdg.portal = {
        enable = true;
        extraPortals = [ pkgs.xdg-desktop-portal-gnome pkgs.xdg-desktop-portal-gtk ];
    };

    hardware.graphics.enable = true;
    security.polkit.enable = true;
    services.dbus.enable = true;
}
