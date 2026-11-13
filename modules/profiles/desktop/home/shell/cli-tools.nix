{ pkgs, ... }:

# Small CLI utilities that don't warrant their own file.

{
    home.packages = with pkgs; [
        fastfetch

        psmisc
        jq
        yq
        libnotify
    ];

    programs.eza = {
        enable = true;
        enableFishIntegration = true; # or enableZshIntegration / enableFishIntegration
        git = true;
        icons = "auto";
    };

    programs.ripgrep = {
        enable = true;
    };

    programs.bat = {
        enable = true;
        # config = {
        #     theme = "Dracula";
        #     italic-text = "always";
        # };
    };
}
