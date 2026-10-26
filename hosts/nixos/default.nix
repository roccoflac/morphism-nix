{ inputs, ... }:

{
  imports = [
    ./hardware.nix
    ../../modules/nixos/system.nix
    ../../modules/nixos/desktop.nix
    ../../modules/nixos/packages.nix
    ../../modules/nixos/users.nix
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
