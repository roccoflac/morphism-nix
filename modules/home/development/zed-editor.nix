{ pkgs, ... }: {

    # Install the necessary binaries globally for your user profile
    home.packages = with pkgs; [
        nixfmt
        nixd
    ];

    programs.zed-editor = {
        enable = true;

        mutableUserSettings = true;

        extensions = [
            "rust"
            "slint"
            "nim"
            "nix"
            "qml"
            "lua"
        ];

        userSettings = {
            theme = {
                mode = "dark";
                light = "Caelestia";
                dark = "Caelestia";
            };
            icon_theme = "Zed (Default)";
            base_keymap = "VSCode";

            ui_font_family = "Figtree";
            ui_font_size = 17.0;

            tab_size = 4;
            show_indent_guides = true;

            buffer_font_family = "Figtree";
            buffer_font_size = 18.0;
            buffer_font_weight = 400.0;
            buffer_line_height = "comfortable";
            buffer_font_fallbacks = [
                "Droid Sans Mono"
                "monospace"
            ];

            project_panel = {
                bold_folder_labels = false;
                folder_indicator = "icon";
                entry_spacing = "comfortable";
                default_width = 250.0;
                dock = "left";
            };

            minimap = {
                show = "never";
            };

            tab_bar = {
                show = false;
            };

            gutter = {
                line_numbers = true;
                code_actions = false;
            };

            status_bar = {
                "experimental.show" = false;
            };

            titlebar = {
                appearance = "system";
            };

            terminal = {
                font_family = "monospace";
                font_size = 16.0;
                line_height = "comfortable";
                blinking = "on";
            };

            cursor_shape = "bar";
            cursor_blink = false;
            cursor_animation = {
                enabled = true;
            };
            hide_mouse = "on_typing";
            reduce_motion = "off";
            unnecessary_code_fade = 0.3;

            telemetry = {
                diagnostics = false;
                metrics = false;
                anthropic_retention = false;
            };

            file_types = {
                qml = [ "*.qml" ];
            };

            load_direnv = "shell_hook";

            languages = {
                Nix = {
                    tab_size = 4;
                    language_servers = [ "nixd" ];
                    formatter = {
                        external = {
                            # Calls nixfmt to syntax-check and structuralise the file,
                            # then uses awk to double the leading whitespace to achieve 4 spaces.
                            command = "sh";
                            arguments = [
                                "-c"
                                "nixfmt | awk '{match($0, /^ */); len=RLENGTH; printf \"%*s%s\\n\", len*2, \"\", substr($0, len+1)}'"
                            ];
                        };
                    };
                };
                Rust = {
                    language_servers = [ "rust-analyzer" ];
                };
                Nim = {
                    language_servers = [ "nimlsp" ];
                };
            };

            lsp = {
                nixd = {
                    binary = {
                        path = "nixd";
                    };
                };
            };
        };
    };
}
