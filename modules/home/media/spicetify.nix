{ pkgs, inputs, ... }:

let
    spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
    imports = [
        inputs.spicetify-nix.homeManagerModules.default
    ];

    programs.spicetify = {
        enable = true;

        enabledCustomApps = with spicePkgs.apps; [
            marketplace
        ];

        # theme = {
        #   name = "caelestia";

        #   # Force Nix to create a live out-of-store symlink rather than copying data to /nix/store
        #   src = config.lib.file.mkOutOfStoreSymlink "/home/rocco/.config/spicetify/Themes";

        #   injectCss = true;
        #   replaceColors = true;
        #   overwriteAssets = true;
        # };

        enabledExtensions = with spicePkgs.extensions; [
            adblockify
            hidePodcasts
        ];
    };
}
