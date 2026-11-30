{ pkgs, ... }:

# DAW + music production plugins. Home-manager-installed; real-time audio
# permissions (the @audio PAM limits) are set system-side in
# modules/profiles/desktop/system/desktop/audio.nix.

{
    home.packages = with pkgs; [

        chow-tape-model
        neural-amp-modeler-lv2
        lsp-plugins
        vital
        surge-xt
        wolf-shaper

        # yabridge itself is built from git master by
        # ~/Projects/yabridge-master-build/build.sh and installed to
        # ~/.local/share/yabridge (yabridgectl's `yabridge_home`). That build
        # also ships the 32-bit host used by the 32-bit plugins below, which
        # pkgs.yabridge does not. Installing pkgs.yabridge here as well would
        # put a second host (reporting plain 5.1.1) ahead of the local one in
        # $PATH and make yabridge warn about a host/library version mismatch.
        # The overlay still supplies pkgs.yabridgectl, which drives the local
        # install.
        yabridgectl

        pwvucontrol
        qpwgraph
    ];
}
