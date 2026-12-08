{ pkgs, inputs, ... }:
{
  programs.librewolf = {
    enable = false;
  };

  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };

  home.packages = [
    inputs.helium.packages.${pkgs.system}.default
  ];
}
