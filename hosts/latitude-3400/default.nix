{ config, pkgs, hostname, username, ... }:
{
    boot.loader.systemd-boot.enable = true;
    boot.loader.efi.canTouchEfiVariables = true;

    networking.hostName = hostname;
    time.timeZone = "America/Denver";

    users.users.${username} = {
        isNormalUser = true;
        extraGroups = [ "networkmanager" "wheel" ];
        initialPassword = "changeme";
    };
}
