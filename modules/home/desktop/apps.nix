{ pkgs, ... }:

# Desktop applications (user-mode).

{
    home.packages = with pkgs; [
        seanime
        ffmpeg
        yt-dlp
        eartag

        cliphist
        wl-clipboard
        kdePackages.plasma-systemmonitor

        bottles

        pandora-launcher
    ];
}
