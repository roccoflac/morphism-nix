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
            ];
            trusted-public-keys = [
                "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            ];
        };

        # storage saving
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
