# Multi-scrobbler scrobble router.
#
# Sonora submits to the ListenBrainz endpoint this service emulates, and
# multi-scrobbler fans every listen out to Koito, Last.fm and ListenBrainz.
# Component credentials live in /etc/multi-scrobbler.env (root:root, mode
# 0600) so they stay out of the Nix store; everything else is passed through
# the environment (multi-scrobbler's ENV config type).
#
# See README.md ("Multi-scrobbler") for the env file and the matching Sonora
# settings.

{ config, pkgs, ... }:

let
    port = 9078;
    # Sonora stores this as the ListenBrainz account token. It is only a
    # match value for the endpoint source, not an upstream credential.
    endpointToken = "sonora-multi-scrobbler";

    # nixpkgs still packages 0.19.2, which always performs an upstream
    # history fetch before scrobbling. Last.fm now rejects free API keys on
    # those history methods (error 33 / Pro Required), causing every
    # scrobble to fail. 0.21.7 detects free keys and disables those reads.
    multiScrobblerSrc = pkgs.fetchFromGitHub {
        owner = "FoxxMD";
        repo = "multi-scrobbler";
        tag = "0.21.7";
        hash = "sha256-WeMfz5z6dCVLKeEyNEPFSGJyaPIMTQR1P5KhgchsenY=";
    };
    multiScrobbler = pkgs.multi-scrobbler.overrideAttrs (finalAttrs: {
        version = "0.21.7";
        src = multiScrobblerSrc;
        # buildNpmPackage preselects npmDeps from the original 0.19.2
        # derivation, so overrideAttrs must also replace npmDeps itself.
        npmDeps = pkgs.fetchNpmDeps {
            name = "multi-scrobbler-0.21.7-npm-deps";
            src = multiScrobblerSrc;
            hash = "sha256-uXaYRPNrZYOFPaKHr7N8ynB9RAZwc4vtd7oaLiMyVx0=";
            fetcherVersion = 2;
        };
    });

    # multi-scrobbler discards LASTFM_SESSION while initializing: in 0.21.7
    # LastfmApiClient.initialize() overwrites the constructor's session with
    # whatever its creds file contains, and that file lives in the data
    # directory (STATE_DIRECTORY = /var/lib/multi-scrobbler), not the config
    # directory. The environment value can therefore only take effect
    # through that file, so keep it in sync with LASTFM_SESSION on every
    # start. The env file is the source of truth: a session created through
    # the Web UI is replaced on the next restart, unless it is copied into
    # LASTFM_SESSION first.
    seedLastfmCreds = pkgs.writeShellScript "multi-scrobbler-seed-lastfm-creds" ''
        set -eu
        umask 077
        creds="''${STATE_DIRECTORY:-/var/lib/multi-scrobbler}/currentCreds-lastfm-''${LASTFM_NAME}.json"
        if [ -z "''${LASTFM_SESSION:-}" ]; then
            echo "LASTFM_SESSION is not set; Last.fm will ask for authentication" >&2
            exit 0
        fi
        if ! printf '%s' "$LASTFM_SESSION" | grep -Eq '^[0-9a-fA-F]{32}$'; then
            echo "LASTFM_SESSION is not a 32-character hex session key (unreplaced placeholder?); leaving Last.fm credentials untouched" >&2
            exit 0
        fi
        current=
        if [ -f "$creds" ]; then
            current=$(sed -n 's/.*"sessionKey"[[:space:]]*:[[:space:]]*"\([^"]*\)".*/\1/p' "$creds" | head -n 1)
        fi
        if [ "$current" != "$LASTFM_SESSION" ]; then
            printf '{"sessionKey":"%s"}\n' "$LASTFM_SESSION" > "$creds"
            echo "Seeded $creds from LASTFM_SESSION" >&2
        fi
    '';
in
{
    users.groups.multi-scrobbler = { };
    users.users.multi-scrobbler = {
        isSystemUser = true;
        group = "multi-scrobbler";
        home = "/var/lib/multi-scrobbler";
        description = "multi-scrobbler scrobble router";
    };

    systemd.services.multi-scrobbler = {
        description = "multi-scrobbler scrobble router";
        wantedBy = [ "multi-user.target" ];
        wants = [ "network-online.target" ];
        after = [ "network-online.target" ];

        # One endpoint source (Sonora) and one client of each kind. The
        # secrets for those clients are read from the environment file.
        environment = {
            BASE_URL = "http://homeserver:${toString port}";
            PORT = toString port;
            TZ = config.time.timeZone;

            LZE_ID = "sonora";
            LZE_NAME = "Sonora";
            LZE_TOKEN = endpointToken;
            LZE_USERNAME = "sonora";

            KOITO_ID = "koito";
            KOITO_NAME = "Koito";
            KOITO_URL = "http://127.0.0.1:4110";

            LASTFM_ID = "lastfm";
            LASTFM_NAME = "Last.fm";
            LASTFM_REDIRECT_URI = "http://homeserver:${toString port}/lastfm/callback";

            LZ_ID = "listenbrainz";
            LZ_NAME = "ListenBrainz";
        };

        serviceConfig = {
            User = "multi-scrobbler";
            Group = "multi-scrobbler";
            ExecStartPre = seedLastfmCreds;
            ExecStart = "${multiScrobbler}/bin/multi-scrobbler";
            Restart = "on-failure";
            RestartSec = 5;

            # Required: KOITO_TOKEN, KOITO_USER, LASTFM_API_KEY,
            # LASTFM_SECRET, LASTFM_SESSION, LZ_TOKEN and LZ_USER.
            EnvironmentFile = "/etc/multi-scrobbler.env";

            StateDirectory = "multi-scrobbler";
            StateDirectoryMode = "0700";
            LogsDirectory = "multi-scrobbler";
            LogsDirectoryMode = "0700";
            ConfigurationDirectory = "multi-scrobbler";
            ConfigurationDirectoryMode = "0700";

            NoNewPrivileges = true;
            PrivateTmp = true;
            ProtectHome = true;
            ProtectSystem = "strict";
            ReadWritePaths = [
                "/var/lib/multi-scrobbler"
                "/var/log/multi-scrobbler"
                "/etc/multi-scrobbler"
            ];
        };
    };

    # Expose the Web UI and ListenBrainz endpoint to the LAN only, matching
    # the Koito pattern. The port stays closed to the wider internet.
    networking.firewall.extraCommands = ''
        iptables -A nixos-fw -p tcp -s 192.168.1.0/24 --dport ${toString port} -j nixos-fw-accept
    '';
}
