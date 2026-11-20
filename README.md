# NixOS configuration

Please use the alias "nix-switch" rather than the usual rebuild command; I have ensured the alias's for buillding correctly match the host name.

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

qBittorrent and Stremio's streaming server run on the homeserver inside a
WireGuard network namespace (`vpnNamespaces.torrent`), so only those two use the
VPN. The rest of the server keeps using the normal network stack. qBittorrent's
Web UI is published on the host's LAN address on port 8080 through the
namespace's port mapping; Stremio's API on port 11470.

As defense-in-depth, qBittorrent also binds libtorrent to the namespace's
WireGuard interface (`Session\Interface=torrent0`). This is redundant with the
namespace kill switch, but it fails closed if the namespace routing is ever
misconfigured.

Before deploying:

* Put the WireGuard config at
  `/var/lib/wireguard/` (`root:root`, mode
  `0600`). The namespace service fails closed if it is missing.
* Adjust `allowedIngress` in `torrent/vpn.nix` if the LAN is not
  `192.168.1.0/24`.
* Downloads land in `/srv/torrents`.
* Port forwarding needs a ProtonVPN WireGuard config generated with
  **NAT-PMP (port forwarding)** enabled; see below.

Open `http://<server-lan-ip>:8080` from the desktop. The credentials are
`admin` plus the password whose PBKDF2 hash is set in
`Preferences.WebUI.Password_PBKDF2` in `torrent/qbittorrent.nix`. No temporary
password is logged, because a hash is already configured. To change the
password, generate a new hash (for example with
[qbittorrent_password](https://codeberg.org/feathecutie/qbittorrent_password))
and put it in the Nix option; a password changed in the Web UI is lost on the
next service start, because the generated config is rewritten then.

### Port forwarding (seeding)

ProtonVPN does not expose a fixed forwarded port. `qbittorrent-portforward`
runs `natpmpc` inside the `torrent` namespace, asks Proton for a UDP and TCP
mapping, renews it every 45 seconds (the lease is 60 seconds), and pushes the
assigned port to qBittorrent through the Web API. It authenticates by source
address (`WebUI\AuthSubnetWhitelist`), so no password is stored for it.
qBittorrent's own UPnP/NAT-PMP is disabled (`Network\PortForwardingEnabled`),
as Proton's manual setup requires.

Prerequisites: a paid ProtonVPN plan, a P2P server, and a WireGuard config
generated with **NAT-PMP (port forwarding)** enabled. Verify from the server
(without installing anything):

```bash
sudo ip netns exec torrent \
  "$(nix build --no-link --print-out-paths nixpkgs#libnatpmp)/bin/natpmpc" \
  -g 10.2.0.1
```

If that does not print a mapping, regenerate the WireGuard config from
ProtonVPN with the NAT-PMP option enabled. Check the service and the current
port with:

```bash
systemctl status qbittorrent-portforward
journalctl -u qbittorrent-portforward -f
```

The namespace firewall accepts new inbound connections on the WireGuard
interface (`torrent0`), so the dynamic port needs no per-port rule. If the
provider assigns a different port, the forwarder updates qBittorrent within
one cycle.

A timer runs `qbittorrent-portforward-check` every five minutes. It fails the
unit if no renewal succeeded in the last three minutes or if qBittorrent's
listen port no longer matches the forwarded one, so `systemctl --failed` and
monitoring will show a silent breakage:

```bash
systemctl list-timers qbittorrent-portforward-check
systemctl start qbittorrent-portforward-check   # run it now
journalctl -u qbittorrent-portforward-check -n 20
```

A healthy check logs `ok: port <n> is forwarded and qBittorrent is listening
on it`. The current port and renewal time are in
`/run/qbittorrent-portforward/status`.

## Seanime anime server

Seanime runs natively as the `seanime` system user, with its data in
`/var/lib/seanime`. No Docker is involved. The Web UI is available at
`http://<server-lan-ip>:43211`; the firewall accepts that port only from
`192.168.1.0/24`. If the LAN subnet ever changes, update that CIDR here, the
`allowedIngress` list in `torrent/vpn.nix`, and the NFS export in `nfs.nix`.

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

## Stremio

Stremio's streaming server runs natively as the `stremio` system user inside the
`torrent` WireGuard namespace, because the torrent engine is part of that
process. The desktop runs `stremio-linux-shell`, which serves the web UI from a
local proxy on `127.0.0.1:11470` and points it at the homeserver's server. No
Docker is involved.

Open Stremio from the desktop launcher (the entry passes the server URL) and
confirm the one-time "Use streaming server at http://homeserver:11470" prompt.
The choice is stored in the Stremio profile, so later launches skip it. If the
profile is ever reset, relaunch from the same entry.

The server has **no authentication**: anyone on the LAN can use its API. It is
reachable only through the namespace port mapping, which is restricted to
`192.168.1.0/24`; never forward 11470 at the router. Casting is disabled and is
not supported by this setup.

Caching and torrent limits live in `/var/lib/stremio-server/server-settings.json`
(8 GiB cache under `/var/cache/stremio-server` on first start). The web UI's
Settings → Streaming can change the cache size; the `bt*` limits are only in the
JSON file. Restart the service after editing it by hand.

The unit is bound to the namespace (`BindsTo=torrent.service`), like
qBittorrent: restarting `torrent` stops it, and it has to be started again
afterwards (`sudo systemctl start stremio-server`). A `nix-switch` handles both.

Service checks:

```bash
systemctl status stremio-server
journalctl -u stremio-server -f
curl -s http://192.168.15.1:11470/settings   # on the server
curl -s http://homeserver:11470/settings     # from the desktop
```

While something plays, `curl -s http://127.0.0.1:11470/stats.json` on the
desktop should stay `{}` — that is the shell's local server, not the one doing
the torrenting.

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

Sonora v0.50 and later can submit to a custom ListenBrainz server, so it now
points at multi-scrobbler instead of scrobbling to Last.fm directly:

```
Sonora -> multi-scrobbler (ListenBrainz endpoint) -> Koito, Last.fm, ListenBrainz
```

See [Multi-scrobbler](#multi-scrobbler-scrobble-router) for the service and
the matching Sonora settings.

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

## Multi-scrobbler scrobble router

`system/media/multi-scrobbler.nix` runs multi-scrobbler as the
`multi-scrobbler` system user. It emulates a ListenBrainz server, accepts
Sonora's submissions there, and forwards every listen to Koito, Last.fm and
ListenBrainz. The Web UI and endpoint are on `http://homeserver:9078`; the
firewall accepts TCP 9078 only from `192.168.1.0/24`.

### Secrets

Credentials are read from `/etc/multi-scrobbler.env`. systemd loads the file
as root before dropping to the service user, so keep it `root:root`, mode
`0600`, and out of this repository:

```bash
sudo install -m 0600 -o root -g root /dev/null /etc/multi-scrobbler.env
sudoedit /etc/multi-scrobbler.env
```

```ini
# Koito: Settings -> API Keys. KOITO_USER is the Koito login name.
KOITO_USER=admin
KOITO_TOKEN=<koito api key>

# Last.fm: the API key, secret and session Sonora was using.
# They are still in ~/.config/sonora/settings.json (or git history).
LASTFM_API_KEY=<last.fm api key>
LASTFM_SECRET=<last.fm shared secret>
LASTFM_SESSION=<last.fm session key>

# ListenBrainz: profile -> User Token.
LZ_USER=<listenbrainz username>
LZ_TOKEN=<listenbrainz user token>
```

multi-scrobbler 0.19.2 ignores `LASTFM_SESSION` while starting: its Last.fm
client overwrites the configured session with whatever its credentials file
contains. The unit therefore rewrites
`/etc/multi-scrobbler/currentCreds-lastfm-Last.fm.json` from `LASTFM_SESSION`
on every start, so `/etc/multi-scrobbler.env` is the source of truth. If you
authenticate through the Web UI instead, copy the resulting session key into
`LASTFM_SESSION`, or it is replaced on the next restart.

`LASTFM_API_KEY`, `LASTFM_SECRET` and `LASTFM_SESSION` must be one matching
set: a session key only works with the API key it was issued for. The symptom
of a mismatch is `Invalid session key - Please re-authenticate` in the Web UI.
Copy the current values from `~/.config/sonora/settings.json` (keys `key`,
`secret` and `session`) rather than an older copy. The unit only writes a
session that is 32 hex characters, so an unreplaced placeholder such as
`<last.fm session key>` is ignored instead of being seeded.

Sonora's direct Last.fm submission is switched off in `sonora.nix`
(`scrobbling.lastfm.enabled = false`), so multi-scrobbler is the only Last.fm
client. Do not re-enable it, or every listen will be scrobbled twice. For the
same reason, leave Koito's optional ListenBrainz relay disabled when using
this setup.

### How the pieces connect

* Sonora (`modules/profiles/desktop/home/media/sonora.nix`) has a
  `scrobbling.listenbrainz` account with `server = "http://homeserver:9078"`.
  Its `session` must equal `LZE_TOKEN` in the multi-scrobbler module
  (currently `sonora-multi-scrobbler`).
* multi-scrobbler's ListenBrainz endpoint source (`LZE_*` environment
  variables in the module) accepts those requests.
* Its Koito, Last.fm and ListenBrainz clients (`KOITO_*`, `LASTFM_*`, `LZ_*`)
  receive every listen. Client IDs are not restricted in the source, so all
  three are used.

### Service checks

```bash
systemctl status multi-scrobbler
journalctl -u multi-scrobbler -f
curl -I http://127.0.0.1:9078      # on the server
curl -I http://homeserver:9078     # from the desktop
```

After editing `/etc/multi-scrobbler.env`, apply it with:

```bash
sudo systemctl restart multi-scrobbler
```

If Last.fm rejects the stored session, open `http://homeserver:9078` and run
the Last.fm authentication flow. The callback is
`http://homeserver:9078/lastfm/callback`.

### Data and backup

The database, cache, dead-letter queue and per-client credentials live in
`/var/lib/multi-scrobbler`; logs are in `/var/log/multi-scrobbler`. Back up
`/var/lib/multi-scrobbler` together with `/etc/multi-scrobbler.env`.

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
- /var/lib/multi-scrobbler and /etc/multi-scrobbler.env (multi-scrobbler database, credentials and secrets).
- hyprland config.
- ~/.config/caelestia subfolders /scripts and /templates (will probalby make this declarative)

sudo nixos-rebuild switch --flake /etc/nixos#desktop
git pull && sudo nixos-rebuild switch --flake /etc/nixos#homeserver

to update yabridge:
sudo nix flake update yabridge-src
# if yabridgectl's cargoHash changed, temporarily set it to `prev.lib.fakeHash`
# in modules/profiles/desktop/system/overlays/yabridge.nix, run
# `nix build --no-link '/etc/nixos#nixosConfigurations.desktop.pkgs.yabridgectl'`,
# and copy the `got: sha256-...` value back into the overlay.

for after new PC:
- remove laptop battery settings
- ensure power profile is correct
