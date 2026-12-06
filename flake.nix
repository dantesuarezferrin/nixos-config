{
    description = "NixOS and Home Manager Config";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    
        niri = {
            url = "github:YaLTeR/niri";
            inputs.nixpkgs.follows = "nixpkgs";
        };
        
        nixvim = {
            url = "github:nix-community/nixvim";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs = { self, nixpkgs, home-manager, niri, nixvim, ... }@inputs:
        let
            system = "x86_64-linux";
            username = "dante";

            mkHost = {
                hostname,
                hasWayland ? true,
                enableVirt ? false, 
            }:
              nixpkgs.lib.nixosSystem {
                inherit system;
                specialArgs = {
                    inherit inputs username hostname hasWayland enableVirt;
                };
                modules = [
                    ./hosts/${hostname}/hardware-configuration.nix
                    ./hosts/${hostname}/default.nix
                    ./modules/nixos/base.nix
                    (nixpkgs.lib.mkIf hasWayland ./modules/nixos/niri.nix)
                    
                    home-manager.nixosModules.home-manager 
                    {
                        home-manager.useGlobalPkgs = true;
                        home-manager.useUserPackages = true;
                        home-manager.backupFileExtension = "hm-bak";
                        home-manager.extraSpecialArgs = {
                            inherit inputs username hostname hasWayland enableVirt;
                        };
                        home-manager.users.${username} = { ... }: {
                            imports = [
                                nixvim.homeModules.nixvim
                                ./modules/home/base.nix
                                ./modules/home/wezterm.nix
                                ./modules/home/tmux.nix
                                ./modules/home/neovim.nix
                                (nixpkgs.lib.mkIf hasWayland ./modules/home/niri.nix)
                            ];
                        };
                    }
                ];

              };
        in {
            nixosConfiguration = {
                latitude-3400 = mkHost {
                    hostname = "latitude-3400";
                    hasWayland = true;
                    enableVirt = true;
                };
            };
        };
}
