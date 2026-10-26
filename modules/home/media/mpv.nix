{ pkgs, ... }:

{
  programs.mpv = {
    enable = true;

    # Add Lua/JS scripts from nixpkgs
    scripts = with pkgs.mpvScripts; [
      modernz
      mpris
      thumbfast
      # mpv-dynamic-crop
    ];

    # Options written to ~/.config/mpv/mpv.conf
    config = {
      osc = "no";
      border = "no";
      title-bar = "no";
      save-position-on-quit = true;
      keep-open = "yes";
      cursor-autohide = 100;

      # Hardware Acceleration & Processing
      profile = "gpu-hq";
      hwdec = "auto";
      deband = true;

      # Smooth Playback
      video-sync = "display-resample";
      interpolation = true;
      tscale = "oversample";

      # High-Quality Scaling Filters
      scale = "ewa_lanczossharp";
      cscale = "ewa_lanczossharp";

      # Lossless WebP Screenshots
      screenshot-format = "webp";
      screenshot-webp-lossless = true;
      screenshot-webp-compression = 4;
      screenshot-directory = "/home/rocco/Pictures/";
      screenshot-template = "%F - [%P] - (%n)";

      # Audio, Languages & Subtitles
      volume-max = 150;
      alang = "jpn,eng";
      slang = "eng,jpn";
      sub-auto = "fuzzy";
      blend-subtitles = "yes";
      sub-font = "Source Sans Pro Semibold";
    };

    scriptOpts = {
      modernz = {
        # Scale down the UI (Default is 1.0)
        scalewindowed = "0.7";
        scalefullscreen = "0.7";

        # Optional: You can fine-tune specific text sizes if needed
        # title_font_size = "18";
      };
    };

    # Keybindings written to ~/.config/mpv/input.conf
    bindings = {
      WHEEL_UP   = "add volume 2";
      WHEEL_DOWN = "add volume -2";
    };
  };
}
