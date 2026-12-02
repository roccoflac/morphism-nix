{ pkgs, ... }: {

    # Install the necessary binaries globally for your user profile
    home.packages = with pkgs; [
        nixfmt
        nixd

        # Rust ( commented because i dont actually use rust )
        # rust-analyzer
        # rustfmt

        # Nim
        nim
        nimlsp

        # QML / Qt
        qt6.qtdeclarative

        # Lua
        lua-language-server
        stylua

        # JSON
        vscode-json-languageserver
        prettier

        # Web
        astro-language-server
        typescript-language-server
    ];

    programs.zed-editor = {
        enable = true;

        mutableUserSettings = true;

        extensions = [
            "Symbols"
            "rust"
            "slint"
            "nim"
            "nix"
            "qml"
            "lua"
            "json"
            "astro"
        ];

        userSettings = {
            theme = {
                mode = "dark";
                light = "Caelestia";
                dark = "Caelestia";
            };
            icon_theme = "Symbols Icon Theme";
            base_keymap = "VSCode";

            disable_ai = true;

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

            toolbar = {
                breadcrumbs = false;
                quick_actions = false;
                selections_menu = false;
            };

            gutter = {
                line_numbers = true;
                code_actions = false;

                # min_line_number_digits: 4;
                # folds: true;
                # runnables: false;
                # breakpoints: false;
                # bookmarks: false;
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
                    format_on_save = "on";
                    formatter = {
                        external = {
                            command = "nixfmt";
                            arguments = [
                                "--indent"
                                "4"
                            ];
                        };
                    };
                };

                # Rust = {
                #     language_servers = [ "rust-analyzer" ];
                #     formatter = "language_server";
                #     format_on_save = "on";
                # };

                Nim = {
                    language_servers = [ "nimlsp" ];
                    formatter = "language_server";
                    format_on_save = "on";
                };

                # Slint = {
                #     formatter = "language_server";
                #     format_on_save = "on";
                # };

                QML = {
                    # Let the installed extension choose its registered server.
                    language_servers = [ "..." ];
                    formatter = "language_server";
                    format_on_save = "on";
                };

                Lua = {
                    formatter = {
                        external = {
                            command = "stylua";
                            arguments = [ "-" ];
                        };
                    };
                    format_on_save = "on";
                };
                JSON = {
                    language_servers = [ "json-language-server" ];
                    formatter = {
                        external = {
                            command = "prettier";
                            arguments = [
                                "--parser"
                                "json"
                            ];
                        };
                    };
                    format_on_save = "on";
                };

                JSONC = {
                    language_servers = [ "json-language-server" ];
                    formatter = {
                        external = {
                            command = "prettier";
                            arguments = [
                                "--parser"
                                "jsonc"
                            ];
                        };
                    };
                    format_on_save = "on";
                };

                Astro = {
                    language_servers = [
                        "astro-language-server"
                        "..."
                    ];
                    format_on_save = "on";

                    formatter = "language_server";
                };
            };

            lsp = {
                nixd = {
                    binary = {
                        path = "nixd";
                    };
                };

                rust-analyzer = {
                    binary = {
                        path = "rust-analyzer";
                    };
                };

                nimlsp = {
                    binary = {
                        path = "nimlsp";
                    };
                };

                json-language-server = {
                    binary = {
                        path = "vscode-json-language-server";
                        arguments = [ "--stdio" ];
                    };
                };

                astro-language-server = {
                    binary = {
                        path = "astro-language-server";
                        arguments = [ "--stdio" ];
                    };
                };
            };
        };
    };
}
