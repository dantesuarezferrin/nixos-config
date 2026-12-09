{ pkgs, ... }:
{
    programs.bash = {
        enable = true;
        initExtra = ''
            update-git() {
                local msg="''${1:-update}"
                git add . && git commit -m "$msg" && git push origin main
            }

            update() {
                local target="''${1:-latitude-3400}"
                sudo nixos-rebuild switch --flake ~/nixos-config#"$target"
            }
            '';
    };
}
