{ pkgs, ... }:

{
    home.packages = with pkgs; [
        chow-tape-model
        neural-amp-modeler-lv2
        vital
        surge-xt
        wolf-shaper
        # tone3000

        # yabridge is built from git master via ~/Projects/yabridge-master-build/build.sh
        # and installed to ~/.local/share/yabridge (`yabridge_home`). Unlike
        # pkgs.yabridge, this build includes the 32-bit host needed for the plugins
        # below. Installing pkgs.yabridge would shadow our local host in $PATH (with
        # 5.1.1) and trigger a version mismatch warning. We only use pkgs.yabridgectl
        # from the overlay to manage this local install.
        yabridgectl

        pwvucontrol
        qpwgraph
    ];

    home.sessionVariables = {
        CLAP_PATH = "$HOME/.nix-profile/lib/clap:/etc/profiles/per-user/$USER/lib/clap:/run/current-system/sw/lib/clap";
        LV2_PATH = "$HOME/.nix-profile/lib/lv2:/etc/profiles/per-user/$USER/lib/lv2:/run/current-system/sw/lib/lv2";
    };
}
