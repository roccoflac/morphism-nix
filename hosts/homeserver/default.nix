# Host glue and generated hardware config. Everything else lives in the profile.

{ ... }:

{
    imports = [
        ./hardware.nix
        ../../profiles/homeserver
    ];

    nixpkgs.config.allowUnfree = true;

    networking.hostName = "homeserver";

    system.stateVersion = "26.05";
}
