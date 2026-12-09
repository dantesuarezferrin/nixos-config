{ pkgs, ... }:
{
    programs.bash = {
        enable = true;
        shellAliases = {
            update-git = "git add . && git commit -m $1 && git push origin main";
            update = "sudo nixos-rebuild switch --flake ~/nixos-config#$1";
        };
    };
}
