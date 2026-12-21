{
    pkgs,
    inputs,
    lib,
    ...
}:

# The Caelestia quickshell shell + CLI.
#
# The theme postHook runs user-maintained scripts in
# ~/.config/caelestia/scripts/ (template-move.sh, config-cleanup.sh). Those are
# mutable, user-managed files intentionally not managed by Home Manager.

let
    # Shared between the shell override and the standalone CLI.
    caelestiaCli = inputs.caelestia-cli.packages.${pkgs.stdenv.hostPlatform.system}.default;
    caelestiaShell =
        inputs.caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.caelestia-shell.override
            {
                withCli = true;
                caelestia-cli = caelestiaCli;
            };
in
{
    imports = [
        inputs.caelestia-shell.homeManagerModules.default
    ];

    # New Caelestia CLI/lib reads config.json (not cli.json). The upstream Home
    # Manager module still generates cli.json, so we manage config.json here.
    xdg.configFile."caelestia/config.json" = {
        force = true;
        text = builtins.toJSON {
            paths = {
                screenshotsDir = "~/Pictures/Screenshots";
                wallpapersDir = "~/Pictures/Wallpapers";
                recordingsDir = "~/Videos/Recordings";
            };

            apps = {
                terminal = [ "foot" ];
                browser = [ "helium" ];
                editor = [ "foot" "-e" "micro" ];
                fileExplorer = [ "nautilus" ];
                audioSettings = [ "pwvucontrol" ];
                shell = [ "fish" ];
            };

            theme = {
                iconTheme = "Papirus-Dark";

                targets = {
                    btop = false;
                    nvtop = false;
                    htop = false;
                    cava = false;
                    warp = false;
                };

                postHook = "$HOME/.config/caelestia/scripts/template-move.sh && $HOME/.config/caelestia/scripts/config-cleanup.sh";
            };
        };
    };

    xdg.configFile."caelestia/shell.json".force = true;

    home.activation.makeCaelestiaConfigWritable = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        for CONFIG_FILE in "$HOME/.config/caelestia/shell.json" "$HOME/.config/caelestia/config.json"; do
            if [ -L "$CONFIG_FILE" ]; then
                TARGET=$(readlink -f "$CONFIG_FILE")
                rm "$CONFIG_FILE"
                cp "$TARGET" "$CONFIG_FILE"
                chmod u+w "$CONFIG_FILE"
            fi
        done
    '';

    programs.caelestia = {
        enable = true;
        systemd = {
            enable = true;
            target = "graphical-session.target";
            environment = [ ];
        };
        package = caelestiaShell;

        cli = {
            enable = true;
            package = caelestiaCli;
        };

        settings = {
            appearance = {
                transparency = {
                    enabled = false;
                };
            };

            background = {
                wallpaperEnabled = true;
            };

            general = {
                apps = {
                    terminal = [ "foot" ];
                    audio = [ "pwvucontrol" ];
                    playback = [ "mpv" ];
                    explorer = [ "nautilus" ];
                };
            };

            bar = {
                activeWindow = {
                    compact = true;
                    inverted = false;
                    showOnHover = false;
                };

                clock = {
                    background = false;
                    showDate = true;
                    showIcon = true;
                    showSeconds = false;
                };

                persistent = true;

                popouts = {
                    activeWindow = false;
                    tray = true;
                };

                showOnHover = false;

                statusIcons = [
                    {
                        enabled = false;
                        id = "lockStatus";
                    }
                    {
                        enabled = true;
                        id = "audio";
                    }
                    {
                        enabled = false;
                        id = "microphone";
                    }
                    {
                        enabled = false;
                        id = "kbLayout";
                    }
                    {
                        enabled = true;
                        id = "network";
                    }
                    {
                        enabled = false;
                        id = "bluetooth";
                    }
                    {
                        enabled = false;
                        id = "battery";
                    }
                ];

                tray = {
                    background = false;
                    compact = false;
                    recolour = false;
                };

                workspaces = {
                    activeTrail = true;
                    showWindows = false;
                    showWindowsOnSpecialWorkspaces = false;
                };
            };

            services = {
                defaultPlayer = "Sonora";
                maxVolume = 1;
                weatherUnits = "Celsius";
            };

            sidebar = {
                enabled = true;
            };

            utilities = {
                toasts = {
                    nowPlaying = false;
                };

                vpn = {
                    enabled = false;
                    selectedProvider = "custom";
                    provider = [
                        {
                            id = "custom";
                            name = "custom";
                            displayName = "Proton VPN";
                            interface = "proton0";

                            connectCmd = [
                                "protonvpn"
                                "connect"
                                "--country"
                                "CH"
                            ];

                            disconnectCmd = [
                                "protonvpn"
                                "disconnect"
                            ];
                        }
                    ];
                };

                quickToggles = [
                    {
                        id = "wifi";
                        enabled = true;
                    }
                    {
                        id = "bluetooth";
                        enabled = true;
                    }
                    {
                        id = "mic";
                        enabled = true;
                    }
                    {
                        id = "settings";
                        enabled = true;
                    }
                    {
                        id = "gameMode";
                        enabled = false;
                    }
                    {
                        id = "dnd";
                        enabled = true;
                    }
                    {
                        id = "vpn";
                        enabled = true;
                    }
                ];
            };
        };
    };
}
