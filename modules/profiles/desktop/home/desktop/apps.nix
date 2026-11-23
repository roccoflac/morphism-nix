{ pkgs, inputs, ... }:

# Desktop applications (user-mode).

{
    home.packages = with pkgs; [
        ffmpeg
        yt-dlp
        eartag

        obsidian

        wl-clipboard

        bottles

        photocraft

        # inputs.serein.packages.${pkgs.stdenv.hostPlatform.system}.default
        # inputs.yapfast.packages.${pkgs.stdenv.hostPlatform.system}.yapfast

        pandora-launcher
    ];
}
