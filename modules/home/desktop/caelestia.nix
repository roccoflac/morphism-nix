{ pkgs, inputs, ... }:

# The Caelestia quickshell shell + CLI.
#
# Hook chain (deliberate, do not remove):
#   * wallpaper postHook runs `sudo -n astra-airlock --sync` — sudo rules for
#     this live in modules/nixos/greeter/airlock.nix.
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

    # programs.quickshell = {
    #   enable = true;
    # };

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
                        enabled = true;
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
            };
        };
    };
}
