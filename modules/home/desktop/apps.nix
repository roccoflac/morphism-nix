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

        bottles

        pandora-launcher
    ];
}
