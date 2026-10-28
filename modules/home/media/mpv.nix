{ pkgs, lib, ... }:

{
    programs.mpv = {
        enable = true;

        scripts = with pkgs.mpvScripts; [
            modernz
            thumbfast
            mpris
            # autoload
        ];

        defaultProfiles = [ "high-quality" ];

        config = {
            osc = false;
            border = false;
            autofit-larger = "90%x90%";
            cursor-autohide = 1000;
            keep-open = true;
            save-position-on-quit = true;

            # --- renderer ---
            vo = "gpu-next";
            hwdec = "auto-safe";

            # --- scaling ---
            scale = "ewa_lanczossharp";
            cscale = "ewa_lanczossharp";
            dscale = "mitchell";
            correct-downscaling = true;
            linear-downscaling = true;
            sigmoid-upscaling = true;

            # --- debanding ---
            deband = true;
            deband-iterations = 2;
            deband-threshold = 35;
            deband-range = 20;
            deband-grain = 6;

            # --- smooth motion ---
            video-sync = "display-resample";
            interpolation = true;
            tscale = "oversample";

            # --- audio ---
            alang = "jpn,ja,eng,en";
            volume-max = 150;
            audio-normalize-downmix = true;

            # --- subtitles ---
            slang = "eng,en,jpn,ja";
            sub-auto = "fuzzy";
            sub-file-paths = "subs:Subs:subtitles:Subtitles";
            blend-subtitles = "yes";
            sub-font = "Source Sans 3";
            sub-bold = true;
            sub-font-size = 48;
            sub-border-size = 2.5;
            sub-shadow-offset = 1;

            # --- cache ---
            cache = true;
            demuxer-max-bytes = "512MiB";
            demuxer-max-back-bytes = "128MiB";

            # --- screenshots ---
            screenshot-format = "webp";
            screenshot-webp-lossless = true;
            screenshot-webp-compression = 4;
            screenshot-directory = "~/Pictures";
            screenshot-template = "%F - [%wH.%wM.%wS.%wT] - (%n)";
        };

        profiles = {
            # lightweight profile
            light = {
                profile-restore = "copy";
                scale = "spline36";
                cscale = "spline36";
                deband = false;
            };
        };

        scriptOpts.modernz = {
            scalewindowed = 0.7;
            scalefullscreen = 0.7;
        };

        bindings = {
            "Shift+RIGHT" = "seek 85";
            "Shift+LEFT" = "seek -85";

            b = "cycle deband; show-text \"Deband: \${deband}\"";
            F1 = "apply-profile light; show-text \"Light profile: on\"";
            F2 = "apply-profile light restore; show-text \"Light profile: off\"";
        };
    };
}
