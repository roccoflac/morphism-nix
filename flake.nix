{
    description = "NixOS config";

    inputs = {
        nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
        nixpkgs-stable.url = "github:nixos/nixpkgs/nixos-26.11";
        nix-flatpak.url = "github:gmodena/nix-flatpak";

        home-manager = {
            url = "github:nix-community/home-manager";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        caelestia-shell = {
            url = "github:caelestia-dots/shell";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        vpn-confinement = {
            url = "github:Maroka-chan/VPN-Confinement";
        };

        helium = {
            url = "github:oxcl/nix-flake-helium-browser";
            inputs.nixpkgs.follows = "nixpkgs";
        };

        sonora = {
            url = "github:sonorahq/sonora/stable";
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

        # serein = {
        #     url = "github:ViceVerse-cz/Serein";
        #     inputs.nixpkgs.follows = "nixpkgs";
        # };

        yabridge-src = {
            url = "github:robbert-vdh/yabridge";
            flake = false;
        };

        reaper-flake = {
            url = "github:9Prestidigitator/reaper-flake";
            inputs.nixpkgs.follows = "nixpkgs";
        };
    };

    outputs =
        inputs@{ nixpkgs, ... }:
        let
            mkHost =
                host:
                nixpkgs.lib.nixosSystem {
                    specialArgs = { inherit inputs; };

                    modules = [
                        ./hosts/${host}/default.nix
                    ];
                };
        in
        {
            nixosConfigurations = {
                desktop = mkHost "desktop";
            }
            // nixpkgs.lib.optionalAttrs (builtins.pathExists ./hosts/homeserver/hardware.nix) {
                homeserver = mkHost "homeserver";
            };
        };
}
