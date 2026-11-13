# Seanime anime/manga media server.
#
# Runs as a normal system service on the host network. Torrent traffic stays
# in the VPN-confined qBittorrent instance; Seanime only talks to it over the
# namespace address (see "Seanime anime server" in the README).
#
# The in-app updater is deliberately not used: the binary lives in the Nix
# store. Bump `version` and `hash` below instead.

{
    lib,
    pkgs,
    ...
}:

let
    port = 43211;
    dataDir = "/var/lib/seanime";

    # Upstream ships a statically linked Linux binary. nixpkgs' seanime 3.10.2
    # currently fails to build against Go 1.27 (the vendored x/net no longer
    # exposes http2.GoAwayError), so pin the official release instead.
    #
    # To bump:
    #   nix store prefetch-file --json \
    #     https://github.com/5rahim/seanime/releases/download/vX.Y.Z/seanime-X.Y.Z_Linux_x86_64.tar.gz \
    #     | jq -r .hash
    seanime = pkgs.stdenvNoCC.mkDerivation rec {
        pname = "seanime";
        version = "3.10.4";

        src = pkgs.fetchurl {
            url = "https://github.com/5rahim/seanime/releases/download/v${version}/seanime-${version}_Linux_x86_64.tar.gz";
            hash = "sha256-dQpBchstBU+c9Gpw7rc4yy4YNLEksVhu0nCYYS/9T1A=";
        };

        nativeBuildInputs = [ pkgs.makeBinaryWrapper ];
        sourceRoot = ".";
        dontStrip = true;

        installPhase = ''
            install -Dm755 seanime $out/bin/seanime
        '';

        # Seanime shells out to ffmpeg/ffprobe for transcoding.
        postFixup = ''
            wrapProgram $out/bin/seanime \
                --prefix PATH : ${lib.makeBinPath [ pkgs.ffmpeg ]}
        '';

        meta = with lib; {
            description = "Open-source media server for anime and manga";
            homepage = "https://seanime.app";
            license = licenses.gpl3Only;
            platforms = [ "x86_64-linux" ];
            mainProgram = "seanime";
        };
    };
in
{
    users.users.seanime = {
        isSystemUser = true;
        group = "users";
        home = dataDir;
        description = "Seanime media server";
    };

    systemd.services.seanime = {
        description = "Seanime media server";
        wantedBy = [ "multi-user.target" ];
        after = [ "network-online.target" ];
        wants = [ "network-online.target" ];

        serviceConfig = {
            Type = "simple";
            User = "seanime";
            Group = "users";
            StateDirectory = "seanime";
            StateDirectoryMode = "0700";
            WorkingDirectory = dataDir;
            Environment = [ "HOME=${dataDir}" ];

            # The server password is set manually in config.toml (outside the
            # Nix store). Fail closed instead of exposing a passwordless UI.
            ExecStartPre = "${pkgs.writeShellScript "seanime-password-check" ''
                config="${dataDir}/config.toml"
                if ! ${pkgs.gawk}/bin/awk '
                    /^\[/ { section = $0 }
                    section == "[server]" && /^[[:space:]]*password[[:space:]]*=/ { found = 1 }
                    END { exit found ? 0 : 1 }
                ' "$config" 2>/dev/null; then
                    echo "seanime: set server.password in $config before starting" >&2
                    # 3 = misconfiguration; do not let Restart=on-failure
                    # spin on it. Restart manually once the file is fixed.
                    exit 3
                fi
            ''}";
            ExecStart = "${seanime}/bin/seanime --datadir ${dataDir} --host 0.0.0.0 --port ${toString port}";

            Restart = "on-failure";
            RestartPreventExitStatus = [ 3 ];
            RestartSec = 5;
            TimeoutStopSec = 30;
            UMask = "0002";
            LimitNOFILE = 65536;

            # Hardening. Keep ProtectSystem=strict but allow the data dir and
            # the NFS-exported library/download tree.
            NoNewPrivileges = true;
            PrivateTmp = true;
            ProtectSystem = "strict";
            ProtectHome = true;
            ReadWritePaths = [ dataDir "/srv" ];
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

    # Library shared with the desktop over NFS. qBittorrent (group users,
    # umask 0002) can write completed downloads here too.
    systemd.tmpfiles.rules = [
        "d /srv/anime 2775 root users -"
    ];

    # Expose the Web UI to the LAN only. The firewall is iptables, so this is
    # inserted before the final reject rule. The port stays closed to the
    # wider internet at the router as well.
    networking.firewall.extraCommands = ''
        iptables -A nixos-fw -p tcp -s 192.168.1.0/24 --dport ${toString port} -j nixos-fw-accept
    '';
}
