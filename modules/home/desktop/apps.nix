{ pkgs, ... }:

# Desktop applications (user-mode).

{
    home.packages = with pkgs; [
        seanime
        ffmpeg
        yt-dlp

        bottles

        pandora-launcher
    ];
}
