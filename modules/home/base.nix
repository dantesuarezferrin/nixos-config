{ inputs, pkgs, username, ... }:
{
    home.username = username;
    home.homeDirectory = "/home/${username}";
    home.stateVersion = "26.11";

    programs.home-manager.enable = true;

    home.packages = with pkgs; [
        ripgrep
        fd
        fzf
        zathura
        brightnessctl
        pamixer
        swaybg
        inputs.devenv.packages.${pkgs.stdenv.hostPlatform.system}.default
    ];
    
    programs.bash.enable = true;

    programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
        config = {
            global = {
                log_filter = "^direnv: export ";
            };
        };
    };
}
