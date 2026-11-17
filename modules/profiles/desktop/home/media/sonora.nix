{ inputs, ... }:

{
    imports = [
        inputs.sonora.homeManagerModules.default
    ];

    programs.sonora = {
        enable = true;

        settings = {
            normalisation = false;
            gapless = true;
            keep_tracks = true;
            cache_gb = 2;
            offline_mode = false;
            stream_quality = "hi-res";

            # Audio Engine Options
            output_device = null;
            output_rate = null;
            output_buffer = null;

            # System & App Behavior
            adaptive_menu = false;
            check_updates = false;
            close_to_tray = false;
            tray_icon = false;
            stay_awake = true;
            language = "auto";
            font = "auto";
            startup = "home";

            # Equalizer Setup
            equalizer = false;

            # Spotify Connect Settings
            spotify_connect = true;
            spotify_connect_name = "both";
            spotify_connect_custom_name = "";

            # Discord Rich Presence Settings
            discord_presence = true;
            discord_name = "artist";
            discord_show_paused = false;
            discord_badge = false;
            discord_without_details = false;
            discord_hide_on_connect = false;
            discord_sonora_button = true;
            discord_provider_button = true;

            # Metadata & Lyrics Integration
            artwork_for_local_files = true;
            lyrics_for_local_files = true;
            local_lyrics_offered = false;
            subsonic_lyrics_offered = true;
            karaoke_lyrics = true;
            blur_lyrics = true;
            romanized_lyrics = true;
            panel_lyrics_scale = 1.0;
            fullscreen_lyrics_scale = 1.0;
            subsonic_format = null;
            subsonic_bitrate = null;

            lyrics_providers = [
                "Local"
                "Spotify"
                "YouTube Music"
                "Apple Music"
                "Musixmatch"
                "LrcLib"
                "Subsonic"
            ];

            lyrics_provider_priority = [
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

            romanization_scripts = {
                japanese = true;
                chinese = true;
                korean = true;
                cyrillic = false;
                greek = false;
                arabic = false;
                other = false;
            };

            # Scrobbling.
            #
            # Last.fm is now handled by multi-scrobbler on the homeserver.
            # Leave Sonora's Last.fm link in place (its credentials are kept
            # in the app's settings) but switch direct submission off so each
            # listen reaches Last.fm only once.
            #
            # ListenBrainz points at multi-scrobbler's endpoint. The session
            # is an arbitrary match token; it must equal LZE_TOKEN in
            # modules/profiles/homeserver/system/media/multi-scrobbler.nix.
            scrobbling = {
                lastfm = {
                    enabled = false;
                };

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
                visualizer = true;
                visualizer_style = "both";
                visualizer_absolute = false;
                player_bar_layout = "classic";
                player_bar_transparent = true;
                icons = "lucide";
                rounding = "round";
                blur = true;
                blur_window = true;
                font_size = 15.0;
                transparent = false;
                transparency = 0.15;
                server_side_decorations = true;
                window_rounding = "square";
                window_controls = true;
                traffic_light_controls = false;
                controls_on_left = false;
                reduce_motion = "system";
                motion_pace = "base";
                battery_saver = "off";
                fullscreen_controls_autohide = "automatic";
                os_fullscreen = true;

                # Keeping theme color overrides blank matching your defaults
                theme_overrides = {
                    background = null;
                    foreground = null;
                    border = null;
                    muted = null;
                    overlay = null;
                    overlay_foreground = null;
                    muted_foreground = null;
                    secondary = null;
                    secondary_hover = null;
                    secondary_active = null;
                    primary = null;
                    primary_foreground = null;
                    primary_hover = null;
                    danger = null;
                    danger_foreground = null;
                    danger_hover = null;
                    popover = null;
                    popover_foreground = null;
                    progress_bar = null;
                    selection = null;
                    sidebar = null;
                    sidebar_accent = null;
                    sidebar_border = null;
                    title_bar_border = null;
                    table_head = null;
                    table_head_foreground = null;
                    table_row_border = null;
                    table_hover = null;
                    table_active = null;
                    table_active_border = null;
                    radius = null;
                    font_size = null;
                };
            };
        };
    };
}
