{ lib, inputs, ... }:

let
    # Sonora 0.55 keeps linked scrobblers as account files rather than
    # settings.toml entries. This token only has to match LZE_TOKEN in
    # profiles/homeserver/system/media/multi-scrobbler.nix; it is not an
    # upstream ListenBrainz credential.
    listenbrainzAccount = builtins.toFile "sonora-listenbrainz-credentials.json" (
        builtins.toJSON {
            session = "sonora-multi-scrobbler";
            server = "http://homeserver:9078";
            name = "multi-scrobbler";
        }
    );
in

{
    imports = [
        inputs.sonora.homeManagerModules.default
    ];

    home.activation.sonoraListenbrainzAccount = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
        account_dir="''${XDG_DATA_HOME:-$HOME/.local/share}/sonora/accounts/scrobbling/listenbrainz"
        $DRY_RUN_CMD install -d -m 0700 "$account_dir"
        $DRY_RUN_CMD install -m 0600 ${listenbrainzAccount} "$account_dir/credentials.json"
    '';

    programs.sonora = {
        enable = true;

        settings = {
            playback = {
                gapless = true;
                normalisation = false;
                skip_ai_music = true;
                stream_quality = "hi-res";
            };

            library = {
                cache_gb = 2;
                keep_tracks = true;
                offline = false;
            };

            general = {
                adaptive_menu = false;
                close_to_tray = false;
                tray_icon = false;
                stay_awake = true;
                language = "auto";
                font = "auto";
                startup = "home";
            };

            updates = {
                check = false;
            };

            spotify = {
                connect = true;
                connect_name = "both";
                connect_custom_name = "";
            };

            discord = {
                presence = true;
                name = "artist";
                show_paused = false;
                badge = false;
                without_details = false;
                hide_on_connect = false;
                sonora_button = true;
                provider_button = true;
                local_artwork = true;
            };

            lyrics = {
                local_files = true;
                karaoke = true;
                blur = true;
                romanized = true;
                panel_scale = 1.0;
                fullscreen_scale = 1.0;

                sources = [
                    "Local"
                    "Spotify"
                    "YouTube Music"
                    "Apple Music"
                    "Musixmatch"
                    "LrcLib"
                    "Subsonic"
                ];

                priority = [
                    "Local"
                    "Subsonic"
                    "Spotify"
                    "YouTube Music"
                    "Apple Music"
                    "Musixmatch"
                    "LrcLib"
                    "Kugou"
                    "NetEase"
                ];

                romanization = {
                    japanese = true;
                    chinese = true;
                    korean = true;
                    cyrillic = false;
                    greek = false;
                    arabic = false;
                    other = false;
                };
            };

            appearance = {
                theme = "caelestia";
                adaptive_theme = false;
                ambient = true;
                ambient_motion = true;
                icons = "lucide";
                font_size = 15.0;
                blur = false;
                fullscreen_controls_autohide = "automatic";
            };

            visualizer = {
                enabled = true;
                style = "both";
                absolute = false;
            };

            player_bar = {
                layout = "classic";
                transparent = true;
            };

            panels = {
                player-end = [ "fullscreen" ];
            };

            window = {
                blur = false;
                transparent = false;
                transparency = 0.15;
                server_side_decorations = true;
                rounding = "square";
                controls = true;
                traffic_lights = false;
                controls_on_left = false;
                os_fullscreen = true;
            };

            motion = {
                reduce = "system";
                pace = "base";
                battery_saver = "off";
            };
        };
    };
}
