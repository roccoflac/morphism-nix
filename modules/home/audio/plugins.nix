{ pkgs, ... }:

# DAW + music production plugins. Home-manager-installed; real-time audio
# permissions (the @audio PAM limits) are set system-side in
# modules/nixos/desktop/audio.nix.

{
    home.packages = with pkgs; [
        reaper
        reaper-sws-extension
        reaper-reapack-extension

        lsp-plugins
        chow-tape-model
        calf
        vital
        # airwindows
        neural-amp-modeler-lv2

        # Listening / monitoring
        pavucontrol
    ];
}
