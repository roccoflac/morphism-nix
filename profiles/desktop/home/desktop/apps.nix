{ pkgs, ... }:

# Desktop applications (user-mode).

{
    home.packages = with pkgs; [
        ffmpeg
        yt-dlp
        eartag

        obsidian

        bottles

        photocraft

        pandora-launcher
    ];
}
