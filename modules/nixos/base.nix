{ config, pkgs, ...}:
{
    nix.settings.experimental-features = [ "nix-command" "flakes" ];
    nixpkgs.config.allowUnfree = true;

    networking.networkmanager.enable = true;
    i18n.defaultLocale = "en_US.UTF-8";

    evironment.systemPackages = with pkgs; [
        git
        neovim
        wget
        curl
        wl-clipboard
    ];

    system.stateVersion = "26.11";
}
