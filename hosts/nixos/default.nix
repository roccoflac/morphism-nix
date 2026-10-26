{ inputs, ... }:

{
  imports = [
    ./hardware.nix
    ../../modules/nixos
  ];

  # nixpkgs.hostPlatform = "x86_64-linux";
  nixpkgs.config.allowUnfree = true;

  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;
    extraSpecialArgs = { inherit inputs; };
    backupFileExtension = "backup";

    users.rocco = {
      imports = [
        ../../modules/home/default.nix
      ];
    };
  };

  system.stateVersion = "26.05";
}
