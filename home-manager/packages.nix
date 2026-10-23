{ pkgs, config, caelestia-shell, spicetify-nix, ... }:
let
  spicePkgs = spicetify-nix.legacyPackages.${pkgs.system};

  caelestiaCli = pkgs.caelestia-cli;
  caelestiaShell =
    caelestia-shell.packages.${pkgs.stdenv.hostPlatform.system}.caelestia-shell.override {
      withCli = true;
      caelestia-cli = caelestiaCli;
    };
in {
  imports = [
    caelestia-shell.homeManagerModules.default
    spicetify-nix.homeManagerModules.default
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
    package = caelestiaShell;

    cli = {
      enable = true;
      package = caelestiaCli;

      settings = {
        theme = {
          enableBtop = false;
          enableNvtop = false;
          enableHtop = false;
          enableCava = false;
          enableWarp = false;

          postHook = "~/.config/caelestia/scripts/template-move.sh && ~/.config/caelestia/scripts/config-cleanup.sh";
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
    # settings = {
    #   gapless = true;
    #   appearance = {
    #     adaptive_theme = false;
    #   };
    # };
  };

  programs.spicetify = {
    enable = true;

    enabledCustomApps = with spicePkgs.apps; [
      marketplace
    ];

    # theme = {
    #   name = "caelestia";
    #   # Path to the folder containing your user.css and colors.ini
    #   src = /. + "/home/rocco/.config/spicetify/themes/caelestia";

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

  services.hyprsunset = {
    enable = true;
    # Optional: configure temperature or gamma settings
    settings = {
      # Add configuration options here
    };
  };

  home.packages = with pkgs; [
    tree
    psmisc
    fastfetch

    yq
    libnotify
    equibop

    mpv
    seanime
    ffmpeg
    yt-dlp
    wf-recorder
    fuzzel

    # Audio
    pavucontrol
    chow-tape-model
    calf
    vital
    lsp-plugins

    bottles
    pandora-launcher
  ];
}
