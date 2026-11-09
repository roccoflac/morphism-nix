# Placeholder host for the home server.
#
# The flake only exposes `nixosConfigurations.homeserver` once ./hardware.nix
# exists, so this configuration is not deployable yet. Before deploying:
#   1. generate ./hardware.nix on the server
#   2. add server-only modules to ../../modules/profiles/homeserver

{ ... }:

{
    imports = [
        ./hardware.nix
        ../../modules/profiles/homeserver
    ];

    nixpkgs.config.allowUnfree = true;

    networking.hostName = "homeserver";

    system.stateVersion = "26.05";
}
