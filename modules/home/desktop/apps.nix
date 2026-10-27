{ pkgs, ... }:

# Desktop applications (user-mode).

{
  home.packages = with pkgs; [
    # equibop

    seanime
    ffmpeg
    yt-dlp

    bottles

    pandora-launcher
  ];
}
