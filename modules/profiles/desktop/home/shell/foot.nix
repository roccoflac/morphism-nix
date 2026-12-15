{
    # foot is the system-wide default terminal (see xdg.terminal-exec in
    # modules/profiles/desktop/system/desktop/hyprland.nix).
    programs.foot = {
        enable = true;

        settings = {
            main = {
                shell = "fish";
                font = "monospace:size=14";
                pad = "10x10";
            };

            # caelestia handles the colors, alpha is at 0.999 because foot is annoying with its window transparency and forces it
            colors-dark = {
                blur = "yes";
                alpha = "0.999";
            };

            cursor = {
                style = "beam";
                blink = "no";
                "beam-thickness" = 2;
            };

            url = {
                launch = "xdg-open \${url}";
            };
        };
    };
}
