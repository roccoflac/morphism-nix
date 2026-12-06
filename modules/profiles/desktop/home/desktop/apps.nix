{ pkgs, inputs, ... }:

# Desktop applications (user-mode).

{
    home.packages = with pkgs; [
        ffmpeg
        yt-dlp
        eartag

        obsidian

        bottles

        photocraft

        # inputs.yapfast.packages.${pkgs.stdenv.hostPlatform.system}.yapfast

        heroic
        pandora-launcher
    ];
}
