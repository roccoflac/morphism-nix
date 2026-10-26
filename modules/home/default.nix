{ inputs, ... }:

{
  home.username = "rocco";
  home.homeDirectory = "/home/rocco";
  home.stateVersion = "26.05";

  imports = [
    ./packages.nix
    # ./reaper.nix
    ./theme.nix
    inputs.sonora.homeManagerModules.default
  ];

  programs.home-manager.enable = true;

}
