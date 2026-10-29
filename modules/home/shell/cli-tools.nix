{ pkgs, ... }:

# Small CLI utilities that don't warrant their own file.

{
    home.packages = with pkgs; [
        tree
        fastfetch

        psmisc
        ripgrep
        jq
        yq
        libnotify
    ];
}
