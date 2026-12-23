# Multi-scrobbler scrobble router.
#
# Sonora submits to the ListenBrainz endpoint this service emulates, and
# multi-scrobbler fans every listen out to Koito and ListenBrainz. Component
# credentials live in /etc/multi-scrobbler.env (root:root, mode 0600) so they
# stay out of the Nix store; everything else is passed through the environment
# (multi-scrobbler's ENV config type).
#
# See README.md ("Multi-scrobbler") for the env file and the matching Sonora
# settings.

{ config, pkgs, ... }:

let
    port = 9078;
    # Sonora stores this as the ListenBrainz account token. It is only a
    # match value for the endpoint source, not an upstream credential.
    endpointToken = "sonora-multi-scrobbler";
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

            LZ_ID = "listenbrainz";
            LZ_NAME = "ListenBrainz";
        };

        serviceConfig = {
            User = "multi-scrobbler";
            Group = "multi-scrobbler";
            ExecStart = "${pkgs.multi-scrobbler}/bin/multi-scrobbler";
            Restart = "on-failure";
            RestartSec = 5;

            # Required: KOITO_TOKEN, KOITO_USER, LZ_TOKEN and LZ_USER.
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
