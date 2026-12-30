{ inputs, ... }:

# Desktop profile. This is the single composition root for the desktop
# machine: it pulls in every NixOS and Home Manager module the desktop uses.
# The host file only supplies machine-specific glue (hardware, hostname, etc.).

{
    imports = [
        # Flake-provided NixOS modules used by this profile.
        inputs.home-manager.nixosModules.default
        inputs.helium.nixosModules.default

        ./system
    ];

    home-manager.users.rocco.imports = [
        inputs.reaper-flake.homeModules.reaper
        inputs.nixcord.homeModules.nixcord
        inputs.nix-flatpak.homeManagerModules.nix-flatpak

        ./home
    ];

    nixpkgs.overlays = [
        (import ./system/overlays/yabridge.nix { inherit inputs; })
        (import ./system/overlays/wine-juce8.nix { inherit inputs; })
    ];
}
