{
  description = "sick ass nixos config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    caelestia-shell = {
      # url = "git+https://github.com/caelestia-dots/shell";
      url = "github:caelestia-dots/shell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak";

    helium = {
      url = "github:oxcl/nix-flake-helium-browser";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    sonora.url = "github:sonorahq/sonora";

    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    reaper-flake = {
      url = "github:9Prestidigitator/reaper-flake";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = {
    nixpkgs,
    home-manager,
    caelestia-shell,
    nix-flatpak,
    helium,
    sonora,
    spicetify-nix,
    reaper-flake,
    ...
  }@inputs:
    {
      nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {

        modules = [
          {
            nixpkgs.hostPlatform = "x86_64-linux";

            home-manager.extraSpecialArgs = {
              inherit inputs sonora caelestia-shell spicetify-nix;
            };
            home-manager.backupFileExtension = "backup";
          }

          ./nixos/configuration.nix
          nix-flatpak.nixosModules.nix-flatpak
          home-manager.nixosModules.default
          helium.nixosModules.default
        ];
      };
    };
}
