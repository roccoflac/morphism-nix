# NixOS configuration

Please use nix-switch to switch; I have ensured the alias's for buillding correctly match the host.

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
│       ├── default.nix           # Homeserver glue: hardware + profile
│   │   └── hardware.nix          # Generated hardware configuration
│
└── modules/
    └── profiles/
        ├── desktop/              # Everything the desktop needs
        │   ├── default.nix       # Profile composition root
        │   ├── system/           # System-level modules
        │   │   ├── desktop/      # Graphical session infrastructure
        │   │   │   ├── audio.nix     # PipeWire, RTKit and audio limits
        │   │   │   ├── ddc.nix       # DDC/CI brightness control
        │   │   │   ├── hyprland.nix  # Hyprland, portals and terminal handling
        │   │   │   ├── keymap.nix    # Keyboard layout
        │   │   │   └── secrets.nix   # GNOME Keyring, Seahorse and libsecret
        │   │   │
        │   │   ├── greeter/
        │   │   │
        │   │   ├── overlays/
        │   │   │   ├── reaper-patchelf.nix
        │   │   │   └── yabridge.nix
        │   │   │
        │   │   └── services/
        │   │
        │   └── home/             # Home Manager configuration
        │       ├── default.nix   # Imports Home Manager modules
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
                ├── media/
                │   ├── default.nix
                │   └── seanime.nix      # Anime media server
                ├── nfs.nix             # Exports /srv to the LAN
                └── torrent/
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
  `/var/lib/wireguard/` (`root:root`, mode
  `0600`). The namespace service fails closed if it is missing.
* Adjust `accessibleFrom` in `torrent/vpn.nix` if the LAN is not
  `192.168.1.0/24`.
* Downloads land in `/srv/torrents`.

Open `http://<server-lan-ip>:8080` from the desktop. On first start
qBittorrent logs a temporary admin password (`journalctl -u qbittorrent`);
set a permanent one via the Web UI or
`Preferences.WebUI.Password_PBKDF2`.

## Seanime anime server

Seanime runs natively as the `seanime` system user, with its data in
`/var/lib/seanime`. No Docker is involved. The Web UI is available at
`http://<server-lan-ip>:43211`; the firewall accepts that port only from
`192.168.1.0/24`.

The package is pinned to the official upstream release rather than nixpkgs'
`seanime` because the current nixpkgs version does not build against Go 1.27.
The in-app updater is not used; bump `version` and `hash` in
`system/media/seanime.nix` instead.

Set the server password before the UI is exposed. The service intentionally
refuses to start until `config.toml` contains one:

```bash
sudo install -d -m 0700 -o seanime -g users /var/lib/seanime
sudo -u seanime tee /var/lib/seanime/config.toml >/dev/null <<'EOF'
[server]
password = "change-me"
EOF
sudo systemctl restart seanime
```

Seanime fills in the remaining defaults on first start. Keep this file out of
the Nix store; edit it and restart the service to change the password.

qBittorrent integration:

* In Seanime, open Settings → Torrent → qBittorrent.
* Host: `192.168.15.1` (the VPN namespace address, **not** the server's LAN IP).
* Port: `8080`, username `admin`, and the qBittorrent Web UI password.
* This works because the host reaches the namespace over the `torrent` bridge.
  `http://<server-lan-ip>:8080` is the port-mapped address for LAN clients and
  does not work from the server itself.
* Keep qBittorrent selected as the default torrent client in Seanime. The
  built-in client is disabled (and would bypass the VPN if enabled).

The anime library lives at `/srv/anime` (`root:users`, mode `2775`), which is
exported over NFS with the rest of `/srv`. Add it under Seanime's library
settings, and optionally point a qBittorrent category at it. Hardware
transcoding is not enabled; the package provides `ffmpeg`/`ffprobe` in `PATH`
for software transcoding. VAAPI can be added later if the server has an Intel
iGPU.

## Shared `/srv` over NFS

The server exports `/srv` to `192.168.1.0/24` with NFSv4, and the desktop
automounts it at `/srv` (`modules/profiles/desktop/system/nfs.nix`). NFS was
chosen over SMB because both machines run NixOS; use Samba instead if
Windows/macOS/other devices also need access.

Permissions:

* `/srv` is `root:users`, mode `2775`, so desktop users can create files at
  the share root while ownership stays with the `users` group.
* `/srv/torrents` is `qbittorrent:users`, mode `2775`.
* `/srv/anime` is `root:users`, mode `2775`, for the Seanime library.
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

Disclaimer: AI was used in this configuration.
I created an original config, but it got very messy. So I handed it to an AI to refactor it cleanly.

I will list stuff that isn't declaritive here as a reminder to what I need to backup:
- REAPER config, the reaper-flake is quite difficult to use cleanly
- ~/.clap, ~/.vst etc. These plugins aren't declaritive as Nix only has so many plugins in its repos.
- XDG User Directories, such as: ~/Pictures, ~/Videos, etc.
- /var/lib/seanime (Seanime database, config, extensions and logs).
- hyprland config.
- ~/.config/caelestia subfolders /scripts and /templates (will probalby make this declaritive)

sudo nixos-rebuild switch --flake /etc/nixos#desktop
git pull && sudo nixos-rebuild switch --flake /etc/nixos#homeserver

TODO:
- 

to update yabridge:
sudo nix flake update yabridge-src
# if yabridgectl's cargoHash changed, temporarily set it to `prev.lib.fakeHash`
# in modules/profiles/desktop/system/overlays/yabridge.nix, run
# `nix build --no-link '/etc/nixos#nixosConfigurations.desktop.pkgs.yabridgectl'`,
# and copy the `got: sha256-...` value back into the overlay.

for after new PC:
- remove laptop battery settings
- ensure power profile is correct
