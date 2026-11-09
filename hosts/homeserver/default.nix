# Placeholder host for the home server.
#
# The flake only exposes `nixosConfigurations.homeserver` once ./hardware.nix
# exists, so this configuration is not deployable yet. Before deploying:
#   1. generate ./hardware.nix on the server
#   2. add server-only modules to ../../modules/profiles/homeserver
#   3. import ./hardware.nix below

{ ... }:

{
    imports = [
        ../../modules/profiles/homeserver
    ];

    networking.hostName = "homeserver";

    # Placeholder until hardware.nix is generated on the server.
    nixpkgs.hostPlatform = "x86_64-linux";

    system.stateVersion = "26.05";
}
