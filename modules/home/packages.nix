{ pkgs, config, inputs, ... }:
let
  spicePkgs = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};

  # requires this to build
  caelestiaCli = pkgs.caelestia-cli;
  caelestiaShell =
    inputs.caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.caelestia-shell.override {
      withCli = true;
      caelestia-cli = caelestiaCli;
    };
in {
  imports = [
    inputs.caelestia-shell.homeManagerModules.default
    inputs.spicetify-nix.homeManagerModules.default
  ];

  # // Terminal and Shell \\ #
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set fish_greeting

      cat ~/.local/state/caelestia/sequences.txt 2> /dev/null

    '';
    shellAliases = {
      nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nix-update = "sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos#nixos";
      nix-clean = "sudo nix-collect-garbage -d";
    };

    functions = {
      fish_prompt = {
        body = ''
          set_color blue
          echo -n (whoami)
          set_color white
          echo -n '@'
          set_color red
          echo -n $hostname
          echo -n ' '
          set_color green
          echo -n (prompt_pwd)
          echo -n ' '
          set_color white
          echo -n '$ '
          set_color normal
        '';
      };
    };
  };

  programs.foot = {
    enable = true;

    settings = {
      main = {
        shell = "fish";
        font = "monospace:size=14";
        pad = "10x10";
      };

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

  programs.micro = {
    enable = true;
    settings = {
      "colorscheme" = "simple";
      "truecolor" = "on";
    };
  };

  # // --- Development --- \\ #
  programs.git = {
    enable = true;
    settings.user = {
      name = "Rocco";
      email = "roccomp4@protonmail.com";
    };
    settings = {
      credential.helper = "store";
    };
  };

  programs.zed-editor = {
    enable = true;

    mutableUserSettings = true;

    extensions = [
      "rust"
      "slint"
      "nim"
      "nix"
      "qml"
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
          language_servers = [ "nixd" ];
          formatter = {
            external = {
              command = "nixfmt";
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
          binary = { path = "nixd"; };
        };
      };
    };
  };

  programs.opencode = {
    enable = true;
  };

  # // --- Desktop --- \\ #
  programs.quickshell = {
    enable = true;
  };

  programs.caelestia = {
    enable = true;
    systemd = {
      enable = true;
      target = "graphical-session.target";
      environment = [];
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
          { enabled = true; id = "lockStatus"; }
          { enabled = true; id = "audio"; }
          { enabled = false; id = "microphone"; }
          { enabled = false; id = "kbLayout"; }
          { enabled = true; id = "network"; }
          { enabled = false; id = "bluetooth"; }
          { enabled = true; id = "battery"; }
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
      discord_presence = false;
      discord_name = "sonora";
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

      # Scrobbling Authentication Token
      scrobbling = {
        lastfm = {
          key = "7a376bbaa8a7289f216ad726eef1c6d9";
          secret = "3e484c152617eb6c4ab36a613fc120ac";
          session = "BkdBgxPyiTr33dVCyISuAUpM9UYt-3Nb";
          name = "rockdocklock";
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
          background = null; foreground = null; border = null; muted = null;
          overlay = null; overlay_foreground = null; muted_foreground = null;
          secondary = null; secondary_hover = null; secondary_active = null;
          primary = null; primary_foreground = null; primary_hover = null;
          danger = null; danger_foreground = null; danger_hover = null;
          popover = null; popover_foreground = null; progress_bar = null;
          selection = null; sidebar = null; sidebar_accent = null;
          sidebar_border = null; title_bar_border = null; table_head = null;
          table_head_foreground = null; table_row_border = null;
          table_hover = null; table_active = null; table_active_border = null;
          radius = null; font_size = null;
        };
      };
    };
  };

  programs.spicetify = {
    enable = true;

    enabledCustomApps = with spicePkgs.apps; [
      marketplace
    ];

    # theme = {
    #   name = "caelestia";

    #   # Force Nix to create a live out-of-store symlink rather than copying data to /nix/store
    #   src = config.lib.file.mkOutOfStoreSymlink "/home/rocco/.config/spicetify/Themes";

    #   injectCss = true;
    #   replaceColors = true;
    #   overwriteAssets = true;
    # };

    enabledExtensions = with spicePkgs.extensions; [
      adblockify
      hidePodcasts
    ];
  };

  programs.swayimg = {
      enable = true;
      initLua = ''
        -- General Window Rules
        swayimg.mode = "viewer"
        swayimg.decoration = false
        swayimg.overlay = false

        -- Typography
        swayimg.text.visible = true
        swayimg.text.font = "JetBrainsMono Nerd Font"
        swayimg.text.size = 18
        swayimg.text.background = 0x881a1a24
        swayimg.text.color = 0xffe3e1e9

        -- Viewer & Gallery Settings
        swayimg.viewer.default_scale = "optimal"
        swayimg.viewer.set_window_background(0xaa141218)
        swayimg.gallery.thumb_size = 180
        swayimg.gallery.aspect = "fill"
        swayimg.gallery.window_color = 0xff141218
        swayimg.gallery.border_color = 0xffa8c7fa
      '';
    };

  programs.mpv = {
    enable = true;

    # Add Lua/JS scripts from nixpkgs
    scripts = with pkgs.mpvScripts; [
      modernz
      mpris
      thumbfast
      # mpv-dynamic-crop
    ];

    # Options written to ~/.config/mpv/mpv.conf
    config = {
      osc = "no";
      border = "no";
      title-bar = "no";
      save-position-on-quit = true;
      keep-open = "yes";
      cursor-autohide = 100;

      # Hardware Acceleration & Processing
      profile = "gpu-hq";
      hwdec = "auto";
      deband = true;

      # Smooth Playback
      video-sync = "display-resample";
      interpolation = true;
      tscale = "oversample";

      # High-Quality Scaling Filters
      scale = "ewa_lanczossharp";
      cscale = "ewa_lanczossharp";

      # Lossless WebP Screenshots
      screenshot-format = "webp";
      screenshot-webp-lossless = true;
      screenshot-webp-compression = 4;
      screenshot-directory = "/home/rocco/Pictures/";
      screenshot-template = "%F - [%P] - (%n)";

      # Audio, Languages & Subtitles
      volume-max = 150;
      alang = "jpn,eng";
      slang = "eng,jpn";
      sub-auto = "fuzzy";
      blend-subtitles = "yes";
      sub-font = "Source Sans Pro Semibold";
    };

    scriptOpts = {
      modernz = {
        # Scale down the UI (Default is 1.0)
        scalewindowed = "0.7";
        scalefullscreen = "0.7";

        # Optional: You can fine-tune specific text sizes if needed
        # title_font_size = "18";
      };
    };

    # Keybindings written to ~/.config/mpv/input.conf
    bindings = {
      WHEEL_UP   = "add volume 2";
      WHEEL_DOWN = "add volume -2";
    };
  };

  # Services
  # services.hyprsunset = {
  #   enable = true;
  #   # Optional: configure temperature or gamma settings
  #   settings = {
  #     # Add configuration options here
  #   };
  # };

  services.cliphist.enable = true;

  services.hyprpolkitagent.enable = true;

  home.packages = with pkgs; [
    tree
    psmisc
    fastfetch

    yq
    libnotify
    equibop

    seanime
    ffmpeg
    yt-dlp
    wf-recorder
    hyprsunset

    # Audio
    pavucontrol

    reaper
    reaper-sws-extension
    reaper-reapack-extension

    lsp-plugins
    chow-tape-model
    calf
    vital
    # airwindows
    neural-amp-modeler-lv2

    bottles
    pandora-launcher
  ];
}
