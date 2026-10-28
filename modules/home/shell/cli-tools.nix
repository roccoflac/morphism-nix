{ pkgs, ... }:

# Small CLI utilities that don't warrant their own file.

{
    home.packages = with pkgs; [
        tree
        psmisc
        fastfetch

        yq
        libnotify
    ];
}
