{ pkgs, ... }:

{
    home.packages = with pkgs; [
        ffmpeg
        yt-dlp
        # eartag

        obsidian

        bottles

        photocraft

        pandora-launcher
    ];
}
