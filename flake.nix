{
    description = "NixOS config";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-24.05";
        nix-flatpak.url = "github:gmodena/nix-flatpak";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        caelestia-shell = {
            url = "github:caelestia-dots/shell";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        astra-airlock = {
            url = "github:AstraSuite/Airlock";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        helium = {
            url = "github:oxcl/nix-flake-helium-browser";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        sonora = {
            url = "github:sonorahq/sonora";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        spicetify-nix = {
            url = "github:Gerg-L/spicetify-nix";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        nixcord = {
            url = "github:4evy/nixcord";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        yapfast = {
            url = "github:yapfast/yapfast";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        yabridge-src = {
            url = "github:robbert-vdh/yabridge";
            flake = false;
        };
    };

    outputs =
        inputs@{ nixpkgs, ... }:
        {
            nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
                specialArgs = { inherit inputs; };

                modules = [
                    ({ ... }: {
                        nixpkgs.overlays = [
                            (import ./modules/nixos/overlays/yabridge.nix { inherit inputs; })
                        ];
                    })

                    ./hosts/nixos/default.nix

                    inputs.nix-flatpak.nixosModules.nix-flatpak
                    inputs.home-manager.nixosModules.default
                    inputs.astra-airlock.nixosModules.default
                    inputs.helium.nixosModules.default
                    inputs.nixcord.nixosModules.default
                ];
            };
        };
}
