{ inputs, ... }:

{
    imports = [
        ./hardware.nix
        ../../modules/profiles/desktop
    ];

    nixpkgs.config.allowUnfree = true;

    home-manager = {
        useGlobalPkgs = true;
        useUserPackages = true;
        extraSpecialArgs = { inherit inputs; };
        backupFileExtension = "backup";
    };

    # don't change.
    system.stateVersion = "26.05";
}
