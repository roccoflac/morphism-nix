# NixOS configuration

## Structure

```
/etc/nixos/
├── flake.nix                     # Flake inputs + host wiring
├── README.md                     # Configuration documentation
│
├── hosts/
│   ├── desktop/
│   │   ├── default.nix           # Desktop glue: hardware + profile
│   │   └── hardware.nix          # Generated hardware configuration
│   └── homeserver/
│       └── default.nix           # Placeholder until the server is set up
│
└── modules/
    └── profiles/
        ├── desktop/              # Everything the desktop needs
        │   ├── default.nix       # Profile composition root
        │   ├── system/           # System-level modules
        │   │   ├── default.nix   # Imports system modules
        │   │   ├── apps.nix      # System-wide applications and policies
        │   │   ├── boot.nix      # Bootloader, kernel and sysctl
        │   │   ├── energy.nix    # Power and storage services
        │   │   ├── fonts.nix     # System fonts
        │   │   ├── locale.nix    # Timezone and locale
        │   │   ├── networking.nix # Hostname and NetworkManager
        │   │   ├── nfs.nix       # Automounts the server's /srv share
        │   │   ├── nix.nix       # Nix settings and garbage collection
        │   │   ├── users.nix     # User accounts and Fish enablement
        │   │   ├── zram.nix      # ZRAM configuration
        │   │   │
        │   │   ├── desktop/      # Graphical session infrastructure
        │   │   │   ├── default.nix
        │   │   │   ├── audio.nix     # PipeWire, RTKit and audio limits
        │   │   │   ├── ddc.nix       # DDC/CI brightness control
        │   │   │   ├── hyprland.nix  # Hyprland, portals and terminal handling
        │   │   │   ├── keymap.nix    # Keyboard layout
        │   │   │   └── secrets.nix   # GNOME Keyring, Seahorse and libsecret
        │   │   │
        │   │   ├── greeter/
        │   │   │   ├── default.nix
        │   │   │   ├── airlock.nix   # Astra Airlock configuration and packaging
        │   │   │   └── patches/
        │   │   │
        │   │   ├── overlays/
        │   │   │   ├── default.nix
        │   │   │   ├── reaper-patchelf.nix
        │   │   │   └── yabridge.nix
        │   │   │
        │   │   └── services/
        │   │       ├── default.nix
        │   │       ├── flatpak.nix
        │   │       └── qbittorrent.nix
        │   │
        │   └── home/             # Home Manager configuration
        │       ├── default.nix   # Imports Home Manager modules
        │       ├── apps.nix      # General user applications
        │       ├── symlink.nix   # User configuration symlinks
        │       │
        │       ├── shell/
        │       ├── development/
        │       ├── desktop/
        │       ├── media/
        │       ├── audio/
        │       └── theming/
        │
        └── homeserver/           # Home server profile
            ├── default.nix
            └── system/
                ├── default.nix
                ├── configuration.nix   # Base system, users and SSH
                ├── energy.nix
                ├── locale.nix
                ├── nfs.nix             # Exports /srv to the LAN
                ├── nix.nix
                ├── zram.nix
                │
                └── torrent/
                    ├── default.nix         # Torrenting composition root
                    ├── qbittorrent.nix     # qBittorrent, confined to the VPN
                    └── vpn.nix             # WireGuard namespace + port mapping
```

## Rules of the house

* One concern per module; a setting's home is the module that owns that
  concern. Flake input imports (sonora, caelestia-shell, spicetify-nix) live
  in the module that consumes them, not in some central import list.
* Import lists only in `default.nix` files.
* Each host imports exactly one profile from `modules/profiles/<host>/`.
  Profiles are self-contained: everything a machine uses must be imported
  there, and a profile must not pull in another host's modules.
* The `homeserver` flake output appears only after `hosts/homeserver/hardware.nix`
  is generated. Until then the repository only evaluates the desktop host.
* `hosts/<host>/` contains only glue + generated hardware config; everything
  else belongs to that host's profile.

## Homeserver torrenting

qBittorrent runs on the homeserver inside a WireGuard network namespace
(`vpnNamespaces.torrent`), so only the torrent client uses the VPN. The rest of
the server keeps using the normal network stack. The Web UI is published on the
host's LAN address on port 8080 through the namespace's port mapping.

As defense-in-depth, qBittorrent also binds libtorrent to the namespace's
WireGuard interface (`Session\Interface=torrent0`). This is redundant with the
namespace kill switch, but it fails closed if the namespace routing is ever
misconfigured.

Before deploying:

* Put the WireGuard config at
  `/var/lib/wireguard/wireguard-protonvpn-CH-1011.conf` (`root:root`, mode
  `0600`). The namespace service fails closed if it is missing.
* Adjust `accessibleFrom` in `torrent/vpn.nix` if the LAN is not
  `192.168.1.0/24`.
* Downloads land in `/srv/torrents`.

Open `http://<server-lan-ip>:8080` from the desktop. On first start
qBittorrent logs a temporary admin password (`journalctl -u qbittorrent`);
set a permanent one via the Web UI or
`Preferences.WebUI.Password_PBKDF2`.

## Shared `/srv` over NFS

The server exports `/srv` to `192.168.1.0/24` with NFSv4, and the desktop
automounts it at `/srv` (`modules/profiles/desktop/system/nfs.nix`). NFS was
chosen over SMB because both machines run NixOS; use Samba instead if
Windows/macOS/other devices also need access.

Permissions:

* `/srv` is `root:users`, mode `2775`, so desktop users can create files at
  the share root while ownership stays with the `users` group.
* `/srv/torrents` is `qbittorrent:users`, mode `2775`.
* qBittorrent runs with primary group `users` and umask `0002`, so new
  downloads are group-writable.
* GID 100 (`users`) is the same on both hosts, so the desktop user can manage
  the files without extra UID mapping.

Do **not** keep the WireGuard private key in `/srv`; it is a network share.
Install it on the server at `/var/lib/wireguard/`, owned `root:root` mode
`0600`.

The desktop mount is `homeserver:/srv`. If the router does not resolve the
`homeserver` hostname, replace it with the server's static IP. Because it is an
automount with `nofail`, the desktop still boots when the server is offline.

## Deliberate quirks & workarounds

These are intentional — investigate before "fixing":

* **Astra Airlock greeter**
  (`modules/profiles/desktop/system/greeter/airlock.nix`): local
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

sudo nixos-rebuild switch --flake /etc/nixos#desktop
git pull && sudo nixos-rebuild switch --flake /etc/nixos#homeserver

TODO:
- 

to update yabridge:
sudo nix flake update yabridge-src

for after new PC:
- remove laptop battery settings
- ensure power profile is correct
