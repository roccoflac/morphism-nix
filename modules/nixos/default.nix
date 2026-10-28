{
    imports = [
        ./boot.nix
        ./zram.nix
        ./nix.nix
        ./locale.nix
        ./networking.nix
        ./users.nix
        ./fonts.nix
        ./apps.nix
        ./energy.nix

        ./desktop
        ./greeter
        ./services
    ];
}
