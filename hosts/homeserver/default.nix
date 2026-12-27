{ ... }:

{
    imports = [
        ./hardware.nix
        ../../profiles/homeserver
    ];

    nixpkgs.config.allowUnfree = true;

    networking.hostName = "homeserver";

    # don't change
    system.stateVersion = "26.05";
}
