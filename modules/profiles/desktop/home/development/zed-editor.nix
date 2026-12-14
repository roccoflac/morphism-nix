{ pkgs, ... }: {

    # Install the necessary binaries globally for your user profile
    home.packages = with pkgs; [
        # JSON
        vscode-json-languageserver
        prettier

        # Lua
        lua-language-server
        stylua

        # Nim
        nim
        nimlsp

        # Nix
        nixfmt
        nixd

        # QML / Qt
        qt6.qtdeclarative

        # Rust
        rust-analyzer
        rustfmt

        # Slint
        slint-lsp
    ];

    programs.zed-editor = {
        enable = true;

        mutableUserSettings = true;

        extensions = [
            "Symbols"

            "json"
            "lua"
            "nim"
            "nix"
            "qml"
            "rust"
            "slint"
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
            ui_font_size = 18;

            tab_size = 4;
            show_indent_guides = true;

            buffer_font_family = "Figtree";
            buffer_font_size = 18;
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
                min_line_number_digits = 0;

                breakpoints = false;
                bookmarks = false;
                runnables = false;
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

                Rust = {
                    language_servers = [ "rust-analyzer" ];
                    formatter = "language_server";
                    format_on_save = "on";
                };

                Nim = {
                    language_servers = [ "nimlsp" ];
                    formatter = "language_server";
                    format_on_save = "on";
                };

                Slint = {
                    language_servers = [ "slint" ];
                    formatter = "language_server";
                    format_on_save = "on";
                };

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

                HTML = {
                    formatter = {
                        external = {
                            command = "prettier";
                            arguments = [
                                "--parser"
                                "html"
                                "--tab-width"
                                "4"
                            ];
                        };
                    };
                    format_on_save = "on";
                };

                CSS = {
                    formatter = {
                        external = {
                            command = "prettier";
                            arguments = [
                                "--parser"
                                "css"
                                "--tab-width"
                                "4"
                            ];
                        };
                    };
                    format_on_save = "on";
                };
            };

            lsp = {
                json-language-server = {
                    binary = {
                        path = "vscode-json-language-server";
                        arguments = [ "--stdio" ];
                    };
                };

                nimlsp = {
                    binary = {
                        path = "nimlsp";
                    };
                };

                nixd = {
                    binary = {
                        path = "nixd";
                    };
                };

                qmlls = {
                    binary = {
                        path = "qmlls";
                    };
                };

                slint = {
                    binary = {
                        path = "slint-lsp";
                    };
                };
            };
        };
    };
}
