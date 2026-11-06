{
    # Keep the default cache.nixos.org substituters / trusted keys declared
    # explicitly (moved verbatim from the old system.nix).
    nix.settings = {
        experimental-features = [
            "nix-command"
            "flakes"
        ];
        max-jobs = 1;
        cores = 2;
        # max-jobs = 3;
        # cores = 6;
        auto-optimise-store = true;
        substituters = [
            "https://cache.nixos.org"
        ];
        trusted-public-keys = [
            "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        ];
    };

    nix.gc = {
        automatic = true;
        dates = "weekly";
        options = "--delete-older-than 7d";
    };

    programs.nix-ld.enable = true;
}
