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
        qpwgraph
    ];

    xdg.desktopEntries.cockos-reaper = {
        name = "REAPER";
        genericName = "Digital Audio Workstation";
        comment = "REAPER";
        exec = "pw-jack reaper %F";
        icon = "cockos-reaper";
        terminal = false;
        type = "Application";
        categories = [
            "Audio"
            "Video"
            "AudioVideo"
            "AudioVideoEditing"
            "Recorder"
        ];
        mimeType = [
            "application/x-reaper-project"
            "application/x-reaper-project-backup"
            "application/x-reaper-theme"
        ];
        settings = {
            StartupWMClass = "REAPER";
        };
    };
}
