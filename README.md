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
                │   ├── koito.nix        # Music scrobbler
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
* Flakes only see Git-tracked files. `git add` a new module before building,
  otherwise evaluation fails with “Path ... is not tracked by Git”. Staging is
  enough; no commit is required.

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
`192.168.1.0/24`. If the LAN subnet ever changes, update that CIDR here, the
`accessibleFrom` list in `torrent/vpn.nix`, and the NFS export in `nfs.nix`.

The package is pinned to the official upstream release rather than nixpkgs'
`seanime` because nixpkgs 3.10.2 does not build against Go 1.27 (the vendored
`x/net` no longer exposes `http2.GoAwayError`). The in-app updater is not used;
bump `version` and `hash` in `system/media/seanime.nix` together:

```bash
nix store prefetch-file --json \
  https://github.com/5rahim/seanime/releases/download/vX.Y.Z/seanime-X.Y.Z_Linux_x86_64.tar.gz \
  | jq -r .hash
```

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
the Nix store; edit it and restart the service to change the password. The
guard exits with status 3 and `RestartPreventExitStatus = 3` stops systemd
retrying, so the unit stays failed instead of restart-looping until you set the
password and run `systemctl restart seanime`.

Service checks:

```bash
systemctl status seanime
journalctl -u seanime -f
curl -I http://127.0.0.1:43211     # on the server
```

qBittorrent integration:

* In Seanime, open Settings → Torrent → qBittorrent.
* Host: `192.168.15.1` (the VPN namespace address, **not** the server's LAN IP).
* Port: `8080`, username `admin`, and the qBittorrent Web UI password.
* Executable: leave **empty**. It is only used by the desktop app to launch a
  local qBittorrent binary; this instance runs as a system service, and an
  empty value makes Seanime skip the process check entirely. The
  getting-started wizard may pre-fill `/usr/bin/qbittorrent`; clear it.
* This works because the host reaches the namespace over the `torrent` bridge.
  `http://<server-lan-ip>:8080` is the port-mapped address for LAN clients and
  does not work from the server itself.
* Keep qBittorrent selected as the default torrent client in Seanime. The
  built-in client is disabled (and would bypass the VPN if enabled).

### Why 192.168.15.1 instead of the LAN IP

The server has two separate network stacks:

* Main host stack: the LAN address (`192.168.1.117` at the time of writing,
  handed out by DHCP).
* `torrent` network namespace: bridge `torrent-br` at `192.168.15.5/24`,
  connected by `veth-torrent` to the namespace at `192.168.15.1/24`.

qBittorrent listens only inside the namespace, and the namespace's default
route is the WireGuard tunnel. From the LAN, the host DNATs TCP 8080 into the
namespace, which is why `http://<server-lan-ip>:8080` works from the desktop.
That DNAT lives in PREROUTING, so it does not apply to traffic the host
originates itself. A host process therefore cannot use the LAN IP:8080 — it
must talk to `192.168.15.1:8080` over the veth.

`192.168.15.1`/`.5` are static defaults of the vpn-confinement module, not
DHCP leases, so they do not drift on their own. They only change if
`namespaceAddress`/`bridgeAddress` are overridden in `torrent/vpn.nix`;
`qbittorrent.nix` derives its listen address from `namespaceAddress`, so keep
both values in the same `/24` if you ever change them.

### Finding the addresses again

From the desktop:

```bash
getent hosts homeserver            # LAN IP, currently 192.168.1.117
curl -I http://homeserver:8080     # LAN-side qBittorrent mapping
```

On the server:

```bash
ip -brief addr                              # host LAN address
ip -brief addr show torrent-br              # bridge 192.168.15.5
sudo ip netns exec torrent ip -brief addr   # namespace 192.168.15.1
sudo ip netns exec torrent ss -ltnp | grep 8080
sudo iptables -t nat -S PREROUTING | grep 8080
systemctl status torrent qbittorrent
```

The declarative source of truth (readable from any checkout):

```bash
nix eval --raw \
  /etc/nixos#nixosConfigurations.homeserver.config.vpnNamespaces.torrent.namespaceAddress
nix eval --raw \
  /etc/nixos#nixosConfigurations.homeserver.config.vpnNamespaces.torrent.bridgeAddress
```

Give the homeserver a DHCP reservation on the router so its LAN address stays
put; the `15.x` addresses are static already. The one related setting that is
**not** declarative is Seanime's saved qBittorrent host — it lives in its
SQLite database (Settings UI), so update it there if the namespace address ever
changes. To avoid that, add a hostname alias derived from the option:

```nix
networking.extraHosts =
    "${config.vpnNamespaces.torrent.namespaceAddress} qbittorrent-ns";
```

Then use `qbittorrent-ns` as Seanime's host instead of the bare IP.

The anime library lives at `/srv/anime` (`root:users`, mode `2775`), which is
exported over NFS with the rest of `/srv`. Add it under Seanime's library
settings, and optionally point a qBittorrent category at it. The VPN namespace
isolates networking only, not the filesystem: qBittorrent and Seanime see the
same host paths, so no path mapping is needed. `/srv/torrents` can be added as
a second library folder (it will also scan incomplete downloads) or a
qBittorrent category can save directly to `/srv/anime`. Both processes run
with group `users`. Hardware transcoding is not enabled; the package provides
`ffmpeg`/`ffprobe` in `PATH` for software transcoding. VAAPI can be added later
if the server has an Intel iGPU.

## Koito music scrobbler

Koito is a ListenBrainz-compatible music scrobbler running natively as the
`koito` system user. No Docker is involved: nixpkgs provides the `koito`
package (currently v0.3.2) and the `services.koito` module, and
`system/media/koito.nix` only overrides the defaults needed for this host.

The Web UI and API are available at:

```
http://<server-lan-ip>:4110
http://homeserver:4110
```

The firewall accepts TCP 4110 only from `192.168.1.0/24`. If the LAN subnet
changes, update the CIDR in `system/media/koito.nix` as well as
`torrent/vpn.nix` and `nfs.nix`. Port 4110 is not forwarded at the router.

### First login and credentials

Koito creates its admin user on first start with:

* Username: `admin`
* Password: `changeme`

**Change the password immediately** from the account settings after the first
login. The password is stored in Koito's SQLite database, not in this repo or
the Nix store. No `KOITO_DEFAULT_PASSWORD` is set in the Nix configuration, so
the well-known default remains active until it is changed in the UI.

`KOITO_LOGIN_GATE=true` is set, so listening statistics are not shown to
anonymous visitors. This is a privacy setting, not a replacement for the
password: anyone who reaches the login page can still try the default
credentials until the password is changed.

### Data and configuration

Koito stores everything in `/var/lib/koito`, owned `koito:koito` with mode
`0700`:

* `koito.db` (plus `-wal`/`-shm` files) — SQLite database with users, listens,
  API keys, and settings.
* `image_cache/` — downloaded artist/album artwork.
* `import/` — drop export files here (see below).
* `import_complete/` — successfully imported files are moved here.

The service is configured entirely through environment variables in
`system/media/koito.nix`. SQLite is the only supported database; it is not
necessary to run PostgreSQL. Koito fetches metadata from MusicBrainz and
artwork from Deezer/Cover Art Archive, so the server needs outbound HTTPS
access (the firewall allows this by default).

If you later need secrets such as a Last.fm API key or a ListenBrainz relay
token, add a root-readable runtime file and point `services.koito.environmentFile`
at it. Do not put secrets in `services.koito.environment`, because that ends up
world-readable in the Nix store.

### Connecting a scrobbler

1. Log in and open **Settings → API Keys**.
2. Copy the generated API key.
3. Point a ListenBrainz-compatible client at:

   ```
   http://homeserver:4110/apis/listenbrainz/1
   ```

   Some clients require the URL without the trailing `/1`, i.e.
   `http://homeserver:4110/apis/listenbrainz`.
4. Use the Koito API key as the ListenBrainz user token.

For Navidrome (if it is added later):

```bash
ND_LISTENBRAINZ_ENABLED=true
ND_LISTENBRAINZ_BASEURL=http://homeserver:4110/apis/listenbrainz/1
```

Then enable **Scrobble to ListenBrainz** under Navidrome's personal settings
and paste the Koito API key.

Sonora cannot submit to Koito: its ListenBrainz client is hardcoded to
`https://api.listenbrainz.org` and has no custom base URL setting. It does
support Maloja with a custom server URL, but Koito does not implement the
Maloja API. Sonora therefore remains on its existing Last.fm scrobbling. To
use Koito with Sonora you would need a translation bridge or upstream support
for a custom ListenBrainz URL.

### Optional ListenBrainz relay

Koito can forward listens it receives on the ListenBrainz API endpoints to
another ListenBrainz-compatible server. This is useful if you want to keep
using ListenBrainz while clients point at Koito. Add the relay settings to
`system/media/koito.nix`:

```nix
services.koito.environment = {
    KOITO_ENABLE_LBZ_RELAY = "true";
    KOITO_LBZ_RELAY_URL = "https://api.listenbrainz.org/1";
};

# Token is read by systemd as root; keep this file out of the store.
services.koito.environmentFile = "/etc/koito.env";
```

Put the token in `/etc/koito.env` (`root:root`, mode `0600`):

```bash
KOITO_LBZ_RELAY_TOKEN=<listenbrainz user token>
```

Then rebuild/restart. Relaying only applies to listens submitted through the
ListenBrainz endpoints; imported history is not relayed.

### Importing old listening history

Koito imports files placed in `/var/lib/koito/import/` when the service starts.
The file name must identify the source:

* ListenBrainz export: `.zip` containing `listenbrainz` in the name.
* Spotify export: `.json` containing `Streaming_History_Audio` in the name.
* Last.fm export: `.json` containing `recenttracks` in the name.
* Maloja export: `.json` containing `maloja` in the name.

Copy the file with the correct ownership (the directory exists after Koito's
first start), then restart Koito:

```bash
sudo install -o koito -g koito -m 0644 \
  ~/listenbrainz-export.zip /var/lib/koito/import/
sudo systemctl restart koito
journalctl -u koito -f
```

Imports are processed one file at a time. ListenBrainz/Last.fm imports can be
slow because MusicBrainz requests are rate-limited to one per second. The files
are moved to `import_complete/` when processed.

### Service checks

```bash
systemctl status koito
journalctl -u koito -f
curl -I http://127.0.0.1:4110     # on the server
curl -I http://homeserver:4110    # from the desktop
```

### Backup

Stop the service before archiving so SQLite's WAL is consistent:

```bash
sudo systemctl stop koito
sudo tar -C /var/lib -czf /srv/koito-$(date +%F).tar.gz koito
sudo systemctl start koito
```

The archive includes the database, API keys, settings, import folders, and
image cache. The image cache can be excluded to save space; it is downloaded
again on demand.

### Forgotten password

The package includes a `reset-password` subcommand that generates a new random
password for the admin user:

```bash
KOITO=$(nix eval --raw /etc/nixos#nixosConfigurations.homeserver.config.services.koito.package)
sudo systemctl stop koito
sudo -u koito env KOITO_CONFIG_DIR=/var/lib/koito "$KOITO/bin/koito" reset-password
sudo systemctl start koito
```

The new password is printed to the terminal. Change it again from the UI after
logging in.

### Exposing it beyond the LAN

The current setup is plain HTTP for the trusted home LAN, so the Koito API key
travels unencrypted over the local network. Before exposing Koito through the
router or a tunnel, put it behind a reverse proxy with TLS (Caddy or nginx) and
change the client endpoint to the HTTPS URL. Also update the firewall rule so
only the proxy can reach port 4110.

### Updates

Koito tracks the flake's nixpkgs input:

```bash
nix flake update nixpkgs
sudo nixos-rebuild switch --flake /etc/nixos#homeserver
```

There is no separate Koito version pin or in-app updater. The version can be
checked with:

```bash
nix eval --raw /etc/nixos#nixosConfigurations.homeserver.config.services.koito.package.version
```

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
- /var/lib/koito (Koito database, API keys, settings and image cache).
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
