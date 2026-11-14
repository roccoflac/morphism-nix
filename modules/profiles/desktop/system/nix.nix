{
    nix = {
        settings = {
            experimental-features = [
                "nix-command"
                "flakes"
            ];
            max-jobs = 2;
            cores = 8; # this gives 8 cores per job, not 8 in total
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
