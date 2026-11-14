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

        # inputs.yapfast.packages.${pkgs.system}.yapfast

        # pandora-launcher
    ];
}
