{
    imports = [
        ./desktop
        # ./greeter # not imported because i currently don't use a greeter. keeping it here though.
        ./hardware
        ./hardware
        ./services
        ./storage

        ./apps.nix
        ./boot.nix
        ./fonts.nix
        ./locale.nix
        ./networking.nix
        ./nfs.nix
        ./nix.nix
        ./nix-ld.nix
        ./power.nix
        ./sudo-rs.nix
        ./users.nix
    ];
}
