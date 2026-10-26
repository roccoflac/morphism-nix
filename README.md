# NixOS configuration

## Structure

```
/etc/nixos/
├── flake.nix                 # flake inputs + host wiring only
├── hosts/nixos/              # this machine's glue (thin by design)
│   ├── default.nix           # imports, nixpkgs config, home-manager glue
│   └── hardware.nix          # generated hardware-configuration (do not hand-edit)
├── modules/nixos/            # reusable system (NixOS) modules
│   ├── default.nix           # import list for everything below
│   ├── boot.nix              # limine, zen kernel, sysctl (everything boot.*)
│   ├── nix.nix               # nix.settings + garbage collection
│   ├── locale.nix            # timezone + locales
│   ├── networking.nix        # hostName, NetworkManager
│   ├── users.nix             # accounts + programs.fish.enable
│   ├── fonts.nix             # fonts
│   ├── apps.nix              # system-scope apps (helium policies, appimage, gpusr, systemPackages)
│   ├── energy.nix            # power/storage services (upower, fstrim, gvfs, ppd)
│   ├── desktop/              # graphical session stack
│   │   ├── hyprland.nix      # compositor, portals, xdg terminal-exec
│   │   ├── audio.nix         # pipewire + rtkit + @audio PAM limits
│   │   ├── ddc.nix           # i2c for DDC/CI brightness (ddcutil)
│   │   ├── keymap.nix        # XKB layout
│   │   └── secrets.nix       # gnome-keyring, seahorse, libsecret
│   ├── greeter/
│   │   ├── airlock.nix       # astra-airlock greeter: patches, packaging, sudo
│   │   └── patches/          # local patches to astra-airlock
│   └── services/
│       ├── flatpak.nix
│       └── qbittorrent.nix   # service + its system user/group
└── modules/home/             # home-manager (user "rocco")
    ├── default.nix           # entry: imports the sections below
    ├── shell/                # fish, foot, small CLI tools
    ├── development/          # git, zed-editor, opencode, micro
    ├── desktop/              # caelestia (shell+cli), session tools, user apps
    ├── media/                # mpv, sonora, spicetify
    ├── audio/                # DAW + plugins; reaper.nix here is DISABLED
    └── theming/              # gtk, cursors, dconf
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
* **reaper.nix is disabled**: blocked on a ReaPack package snapshot (run
  REAPER once to generate it) and on the `[reaper] tcpalign` bitfield that
  the home-manager option can't express. Header in the file has full
  re-enable steps. Nothing imports it.
* **micro desktop entry**: launched via the `micro-themed` wrapper (foot +
  `fish -ic 'micro $argv'`) so selected files become `$argv`. The body was
  accidentally clobbered to a placeholder in an old commit and has been
  restored verbatim from git history.
* **`LC_MESSAGES` is en_US** among en_GB locales in locale.nix.
* **Helium browser**: carries managed-bookmark policies incl. a deliberate
  "playstream" JS bookmarklet. The commented `ladybird`, `airwindows`,
  `hyprsunset`, Proton-Pass extension force-list, `reaper-flake` input and
  `spicetify theme` blocks are parked experiments — don't delete.
* **REAPER segfault workaround** (`modules/nixos/overlays/reaper-patchelf.nix`):
  patchelf 0.19.x corrupts REAPER's prebuilt binary (instant segfault;
  even `reaper --version` dumps core). The overlay pins the patchelf on
  reaper's own build PATH to the last known-good 0.15.5 and sets
  `dontPatchELF`. Undo (once NixOS/patchelf + nixpkgs are fixed): remove the
  `nixpkgs.overlays` line in `hosts/nixos/default.nix`, delete the overlay
  dir, rebuild.
* **Commented-out blocks everywhere are preserved intentionally** (moved
  verbatim during refactorings).

Disclaimer: AI was used in this configuration.
I created an original config, but it got very messy. So I handed it to an AI to refactor it in a clean way.
