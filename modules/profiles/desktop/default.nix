{ inputs, ... }:

# Desktop profile. This is the single composition root for the desktop
# machine: it pulls in every NixOS and Home Manager module the desktop uses.
# The host file only supplies machine-specific glue (hardware, hostname, etc.).

{
    imports = [
        # Flake-provided NixOS modules used by this profile.
        inputs.nix-flatpak.nixosModules.nix-flatpak
        inputs.home-manager.nixosModules.default
        inputs.astra-airlock.nixosModules.default
        inputs.helium.nixosModules.default
        inputs.nixcord.nixosModules.default

        ./system
    ];

    nixpkgs.overlays = [
        (import ./system/overlays/yabridge.nix { inherit inputs; })
    ];

    home-manager.users.rocco.imports = [
        ./home
    ];
}
