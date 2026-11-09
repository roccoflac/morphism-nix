{
    nix = {
        settings = {
            experimental-features = [
                "nix-command"
                "flakes"
            ];
            max-jobs = 1;
            cores = 2;
            substituters = [
                "https://cache.nixos.org"
            ];
            trusted-public-keys = [
                "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
            ];
        };

        gc = {
            automatic = true;
            dates = "02:45";
            options = "--delete-older-than 30d";
        };

        optimise = {
            automatic = true;
            dates = [ "03:15" ];
        };
    };
}
