{ inputs, ... }:

{
  imports = [
    ./hardware.nix
    ../../modules/nixos
  ];

  # nixpkgs.hostPlatform = "x86_64-linux";
  nixpkgs.config.allowUnfree = true;

  # Repo-local pkg overlays. Currently holds ONLY a temporary workaround;
  # see modules/nixos/overlays/ for removal instructions.
  nixpkgs.overlays = [ (import ../../modules/nixos/overlays) ];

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
