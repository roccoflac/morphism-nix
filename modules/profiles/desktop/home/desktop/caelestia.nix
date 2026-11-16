{
    pkgs,
    inputs,
    lib,
    ...
}:

# The Caelestia quickshell shell + CLI.
#
# Hook chain (deliberate, do not remove):
#   * wallpaper postHook runs `sudo -n astra-airlock --sync` — sudo rules for
#     this live in modules/profiles/desktop/system/greeter/airlock.nix.
#   * theme postHook first runs out-of-tree scripts the user maintains in
#     ~/.config/caelestia/scripts/ (template-move.sh, config-cleanup.sh),
#     then triggers the astra-airlock sync. Those scripts are mutable,
#     user-managed files intentionally NOT managed by home-manager.

let
    # requires this to build
    caelestiaCli = pkgs.caelestia-cli;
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

    xdg.configFile."caelestia/shell.json".force = true;

    home.activation.makeCaelestiaConfigWritable = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        CONFIG_FILE="$HOME/.config/caelestia/shell.json"
        if [ -L "$CONFIG_FILE" ]; then
                                                                        TARGET=$(readlink -f "$CONFIG_FILE")
                                                                        rm "$CONFIG_FILE"
                                                                        cp "$TARGET" "$CONFIG_FILE"
                                                                        chmod u+w "$CONFIG_FILE"
        fi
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

            settings = {
                wallpaper = {
                    postHook = "sudo -n astra-airlock --sync";
                };
                theme = {
                    iconTheme = "Papirus-Dark";
                    enableBtop = false;
                    enableNvtop = false;
                    enableHtop = false;
                    enableCava = false;
                    enableWarp = false;

                    postHook = "$HOME/.config/caelestia/scripts/template-move.sh && $HOME/.config/caelestia/scripts/config-cleanup.sh && sudo -n astra-airlock --sync";
                };

            };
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
                        enabled = true;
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
                    selectedProvider = "custom";
                    provider = [
                        {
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
