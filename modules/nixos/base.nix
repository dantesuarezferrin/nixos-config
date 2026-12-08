{ config, pkgs, ...}:
{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;

  networking = {
    networkmanager = {
        enable = true;
        dns = "none";
    };
    enableIPv6 = false;
    resolvconf.enable = false;
    nameservers = [ "9.9.9.9" "8.8.8.8" ];
  };
  services.resolved.enable = false;

  i18n.defaultLocale = "en_US.UTF-8";

  environment.systemPackages = with pkgs; [
    git
    neovim
    wget
    curl
    wl-clipboard
    fastfetch
    htop
    bluetui
  ];

  console.keyMap = "la-latin1";

  system.stateVersion = "26.11";
}
