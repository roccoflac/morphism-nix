{ pkgs, inputs, ... }:

# Desktop applications (user-mode).

{
    home.packages = with pkgs; [
        # seanime
        ffmpeg
        yt-dlp
        eartag

        obsidian

        cliphist
        wl-clipboard

        bottles

        # inputs.yapfast.packages.${pkgs.system}.yapfast

        # pandora-launcher
    ];
}
