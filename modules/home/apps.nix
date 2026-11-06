{ pkgs, ... }:

# for stuff that doesnt exactly fit in elsewhere, and doesnt warrent a new file/module

{
    home.packages = with pkgs; [
        # steam-run
    ];

    home.sessionVariables = {
        LD_LIBRARY_PATH = "$LD_LIBRARY_PATH:/run/current-system/sw/share/nix-ld/lib";
    };
}
