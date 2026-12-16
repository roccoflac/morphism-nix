{ inputs, ... }:

{
    imports = [
        inputs.sonora.homeManagerModules.default
    ];

    programs.sonora = {
        enable = true;

        settings = {
            # Playback & Library
            playback = {
                normalisation = false;
                gapless = true;
                stream_quality = "hi-res";
            };

            library = {
                keep_tracks = true;
                cache_gb = 2;
                offline = false;
            };

            # System & App Behavior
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

            # Spotify Connect Settings
            spotify = {
                connect = true;
                connect_name = "both";
                connect_custom_name = "";
            };

            # Discord Rich Presence Settings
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

            # Metadata & Lyrics Integration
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

            # Scrobbling
            #
            # Last.fm is handled by multi-scrobbler on the homeserver.
            # Keep direct submission off to avoid duplicate scrobbles.
            #
            # ListenBrainz points at multi-scrobbler's endpoint.
            scrobbling = {
                listenbrainz = {
                    session = "sonora-multi-scrobbler";
                    server = "http://homeserver:9078";
                    name = "multi-scrobbler";
                    enabled = true;
                };
            };

            # Interface & Visual Elements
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
