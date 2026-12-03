{
    nix = {
        settings = {
            experimental-features = [
                "nix-command"
                "flakes"
            ];

            max-jobs = 2;
            cores = 9; # cores per job, not total cores.

            substituters = [
                "https://cache.nixos.org"
                "https://sonora.cachix.org"
            ];

            trusted-public-keys = [
                "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
                "sonora.cachix.org-1:qbPeDsvZPbwUWHpQS5Oe0bjz5oHAVscHem+MCzwrc9Q="
            ];
        };

        # Storage saving
        gc = {
            automatic = true;
            dates = "weekly";
            options = "--delete-older-than 7d";
        };

        optimise = {
            automatic = true;
            dates = [ "weekly" ];
        };
    };
}
