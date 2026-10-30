{
    imports = [
        ./boot.nix
        ./energy.nix
        ./zram.nix
        ./graphics.nix
        ./users.nix
        ./nix.nix
        ./networking.nix
        ./apps.nix
        ./fonts.nix
        ./locale.nix

        ./desktop
        ./greeter
        ./services
    ];
}
