{ pkgs, ... }:

# DAW + music production plugins. Home-manager-installed; real-time audio
# permissions (the @audio PAM limits) are set system-side in
# modules/profiles/desktop/system/desktop/audio.nix.

{
    home.packages = with pkgs; [
        reaper
        reaper-sws-extension
        reaper-reapack-extension

        chow-tape-model
        neural-amp-modeler-lv2
        lsp-plugins
        vital
        surge-xt
        dexed

        yabridge
        yabridgectl

        pavucontrol
    ];
}
