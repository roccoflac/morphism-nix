# NixOS configuration

## Structure

```
/etc/nixos/
├── flake.nix                     # Flake inputs + host wiring
├── README.md                     # Configuration documentation
│
├── hosts/
│   └── nixos/
│       ├── default.nix           # Host configuration and module wiring
│       └── hardware.nix          # Generated hardware configuration
│
└── modules/
    ├── nixos/                    # Reusable system-level modules
    │   ├── default.nix           # Imports system modules
    │   ├── apps.nix              # System-wide applications and policies
    │   ├── boot.nix              # Bootloader, kernel and sysctl
    │   ├── energy.nix            # Power and storage services
    │   ├── fonts.nix             # System fonts
    │   ├── locale.nix            # Timezone and locale
    │   ├── networking.nix        # Hostname and NetworkManager
    │   ├── nix.nix               # Nix settings and garbage collection
    │   ├── users.nix             # User accounts and Fish enablement
    │   ├── zram.nix              # ZRAM configuration
    │   │
    │   ├── desktop/              # Graphical session infrastructure
    │   │   ├── default.nix       # Imports desktop modules
    │   │   ├── audio.nix         # PipeWire, RTKit and audio limits
    │   │   ├── ddc.nix           # DDC/CI brightness control
    │   │   ├── hyprland.nix      # Hyprland, portals and terminal handling
    │   │   ├── keymap.nix        # Keyboard layout
    │   │   └── secrets.nix       # GNOME Keyring, Seahorse and libsecret
    │   │
    │   ├── greeter/
    │   │   ├── default.nix       # Greeter module imports
    │   │   ├── airlock.nix       # Astra Airlock configuration and packaging
    │   │   └── patches/
    │   │       ├── astra-airlock-sessions.patch
    │   │       └── astra-airlock-version.patch
    │   │
    │   └── services/
    │       ├── default.nix       # Imports service modules
    │       ├── flatpak.nix       # Flatpak
    │       └── qbittorrent.nix   # qBittorrent service and user/group
    │
    └── home/                     # Home Manager configuration
        ├── default.nix           # Imports Home Manager modules
        ├── apps.nix              # General user applications
        ├── symlink.nix           # User configuration symlinks
        │
        ├── shell/
        │   ├── default.nix       # Shell module imports
        │   ├── cli-tools.nix     # Command-line utilities
        │   ├── fish.nix          # Fish shell
        │   └── foot.nix          # Foot terminal
        │
        ├── development/
        │   ├── default.nix       # Development module imports
        │   ├── git.nix           # Git
        │   ├── opencode.nix      # OpenCode
        │   └── zed-editor.nix    # Zed editor and tooling
        │
        ├── desktop/
        │   ├── default.nix       # Desktop module imports
        │   ├── apps.nix          # Desktop applications
        │   ├── caelestia.nix     # Caelestia shell and CLI
        │   ├── micro.nix         # Micro editor
        │   ├── nixcord.nix       # Equicord setup
        │   └── tools.nix         # Desktop and session utilities
        │
        ├── media/
        │   ├── default.nix       # Media module imports
        │   ├── mpv.nix           # MPV
        │   ├── sonora.nix        # Sonora
        │   └── spicetify.nix     # Spicetify
        │
        ├── audio/
        │   ├── default.nix       # Audio module imports
        │   └── plugins.nix       # DAW and plugins
        │
        └── theming/
            ├── default.nix       # Theming module imports
            ├── cursor.nix        # Cursor theme
            └── gtk.nix           # GTK theme and configuration
```

## Rules of the house

* One concern per module; a setting's home is the module that owns that
  concern. Flake input imports (sonora, caelestia-shell, spicetify-nix) live
  in the module that consumes them, not in some central import list.
* Import lists only in `default.nix` files.
* `hosts/nixos/` contains only glue + generated hardware config; everything
  else belongs to `modules/`.

## Deliberate quirks & workarounds

These are intentional — investigate before "fixing":

* **Astra Airlock greeter** (`modules/nixos/greeter/airlock.nix`): local
  patches fix an upstream build break (undefined version variable / CMake
  VERSION). The wrapper adds QML import paths (M3Shapes, caelestia plugin)
  and PYTHONPATH (caelestia CLI, materialyoucolor, pillow) because
  upstream's derivation omits them; without it greetd restart-loops.
  The package is installed system-wide only so `astra-airlock --sync`
  can be called by users (upstream greetd module doesn't install it), and
  there are NOPASSWD sudo rules for `--sync`.
* **Caelestia hook chain**: wallpaper/theme changes trigger
  `sudo -n astra-airlock --sync` (see fish config + caelestia CLI settings).
  The theme postHook also runs *mutable, user-managed* scripts in
  `~/.config/caelestia/scripts/` (`template-move.sh`, `config-cleanup.sh`)
  which are deliberately NOT in this repo.
* **fish interactiveShellInit** cats `~/.local/state/caelestia/sequences.txt`
  — Caelestia lock/boot sequences; leaves messages if state missing.
* **micro desktop entry**: launched via the `micro-themed` wrapper (foot +
  `fish -ic 'micro $argv'`) so selected files become `$argv`. The body was
  accidentally clobbered to a placeholder in an old commit and has been
  restored verbatim from git history.
* **`LC_MESSAGES` is en_US** among en_GB locales in locale.nix.
* **Helium browser**: carries managed-bookmark policies incl. a deliberate
  "playstream" JS bookmarklet. The commented `ladybird`, `airwindows`,
  `hyprsunset`, Proton-Pass extension force-list and `spicetify theme` blocks 
  are parked experiments — don't delete.

Disclaimer: AI was used in this configuration.
I created an original config, but it got very messy. So I handed it to an AI to refactor it cleanly.

I will list stuff that isn't declaritive here as a reminder to what I need to backup:
- REAPER config, the reaper-flake is quite difficult to use cleanly
- ~/.clap, ~/.vst etc. These plugins aren't declaritive as Nix only has so many plugins in its repos.
- XDG User Directories, such as: ~/Pictures, ~/Videos, etc.
- hyprland config.
- ~/.config/caelestia subfolders /scripts and /templates (will probalby make this declaritive)

TODO:
- 

to update yabridge:
sudo nix flake update yabridge-src

for after new PC:
- remove laptop battery settings
- ensure power profile is correct



Make /hosts have stuff like

/hosts/desktop
/hosts/server

and then profiles
