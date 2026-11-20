# Stremio streaming server.
#
# The torrent engine lives in this process, so the whole service runs inside the
# `torrent` WireGuard namespace (see torrent/vpn.nix). Only the HTTP API is
# published to the LAN; the desktop's stremio-linux-shell uses it as its
# streaming server (see "Stremio" in the README).
#
# The API has no authentication. Keep 11470 on the LAN and never forward it at
# the router.

{
    lib,
    pkgs,
    ...
}:

let
    dataDir = "/var/lib/stremio-server";
    cacheDir = "/var/cache/stremio-server";

    # server.js is the upstream bundle shipped by stremio-service. Using it
    # directly avoids pulling in the tray application and its GUI closure.
    server = pkgs.stremio-service.passthru.server;

    # Seeded on first start only. Afterwards the file is changed from the web
    # UI (cache size/location) or by hand (torrent limits).
    settingsFile = pkgs.writeText "stremio-server-settings.json" (builtins.toJSON {
        cacheRoot = cacheDir;
        cacheSize = 8 * 1024 * 1024 * 1024;
        btMaxConnections = 200;
        btDownloadSpeedSoftLimit = 50 * 1024 * 1024;
        btDownloadSpeedHardLimit = 75 * 1024 * 1024;
        localAddonEnabled = false;
    });
in
{
    users.users.stremio = {
        isSystemUser = true;
        group = "stremio";
        home = dataDir;
        description = "Stremio streaming server";
    };
    users.groups.stremio = { };

    systemd.services.stremio-server = {
        description = "Stremio streaming server";
        wantedBy = [ "multi-user.target" ];
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];

        vpnConfinement = {
            enable = true;
            vpnNamespace = "torrent";
        };

        environment = {
            HOME = dataDir;
            APP_PATH = cacheDir;
            SETTINGS_PATH = dataDir;
            NO_HTTPS_SERVER = "1";
            CASTING_DISABLED = "1";
            FFMPEG_BIN = "${pkgs.jellyfin-ffmpeg}/bin/ffmpeg";
            FFPROBE_BIN = "${pkgs.jellyfin-ffmpeg}/bin/ffprobe";
        };

        serviceConfig = {
            Type = "simple";
            User = "stremio";
            Group = "stremio";
            StateDirectory = "stremio-server";
            CacheDirectory = "stremio-server";
            WorkingDirectory = dataDir;

            ExecStartPre = pkgs.writeShellScript "stremio-server-seed-settings" ''
                if [ ! -e ${dataDir}/server-settings.json ]; then
                    install -m 0640 ${settingsFile} ${dataDir}/server-settings.json
                fi
            '';
            ExecStart = "${pkgs.nodejs}/bin/node ${server}";

            Restart = "on-failure";
            RestartSec = 5;
            TimeoutStopSec = 30;
            UMask = "0027";
            LimitNOFILE = 65536;

            # Hardening. Node's JIT needs writable executable memory, so
            # MemoryDenyWriteExecute must stay off.
            NoNewPrivileges = true;
            PrivateTmp = true;
            PrivateDevices = true;
            ProtectSystem = "strict";
            ProtectHome = true;
            ProtectClock = true;
            ProtectHostname = true;
            ProtectKernelLogs = true;
            ProtectKernelModules = true;
            ProtectKernelTunables = true;
            ProtectControlGroups = true;
            RestrictSUIDSGID = true;
            LockPersonality = true;
            RestrictAddressFamilies = [
                "AF_INET"
                "AF_INET6"
                "AF_UNIX"
                "AF_NETLINK"
            ];
        };
    };
}
