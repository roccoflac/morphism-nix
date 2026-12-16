# ProtonVPN assigns a forwarded port over NAT-PMP and expires it after 60
# seconds. This service keeps the mapping alive, then tells qBittorrent which
# port to listen on, so incoming peers can reach it.
#
# It runs inside the "torrent" namespace, so natpmpc talks to Proton's gateway
# through the WireGuard interface and the API call stays local.

{
    config,
    pkgs,
    ...
}:

let
    api = "http://${config.vpnNamespaces.torrent.namespaceAddress}:${
        toString config.services.qbittorrent.webuiPort
    }/api/v2";

    # Written after every successful renewal, read by the check service.
    stateDir = "/run/qbittorrent-portforward";

    portForwarder = pkgs.writeShellApplication {
        name = "qbittorrent-portforward";
        runtimeInputs = with pkgs; [
            coreutils
            curl
            gnused
            libnatpmp
        ];

        text = ''
            api=${api}
            gateway=10.2.0.1
            stateDir=${stateDir}
            last=

            while true; do
                if ! udp=$(natpmpc -a 1 0 udp 60 -g "$gateway" 2>&1); then
                    echo "natpmpc UDP request failed; retrying in 10s" >&2
                    sleep 10
                    continue
                fi

                if ! tcp=$(natpmpc -a 1 0 tcp 60 -g "$gateway" 2>&1); then
                    echo "natpmpc TCP request failed; retrying in 10s" >&2
                    sleep 10
                    continue
                fi

                udp_port=$(printf '%s\n' "$udp" | sed -n 's/^Mapped public port \([0-9][0-9]*\).*/\1/p')
                tcp_port=$(printf '%s\n' "$tcp" | sed -n 's/^Mapped public port \([0-9][0-9]*\).*/\1/p')
                port="''${udp_port:-$tcp_port}"

                if [ -z "$port" ]; then
                    echo "could not parse a port from natpmpc output" >&2
                    printf '%s\n' "$udp" "$tcp" >&2
                    sleep 10
                    continue
                fi

                if [ -n "$tcp_port" ] && [ "$tcp_port" != "$udp_port" ]; then
                    echo "warning: UDP port $udp_port differs from TCP port $tcp_port; using $port" >&2
                fi

                if [ "$port" != "$last" ]; then
                    echo "provider forwarded port is $port"
                fi

                if curl --fail --silent --show-error \
                    --request POST \
                    --data-urlencode "json={\"listen_port\":$port,\"upnp\":false}" \
                    "$api/app/setPreferences" > /dev/null; then
                    last="$port"
                    tmp=$(mktemp "$stateDir/.status.XXXXXX")
                    printf 'port=%s\nupdated=%s\n' "$port" "$(date +%s)" > "$tmp"
                    mv "$tmp" "$stateDir/status"
                else
                    echo "failed to set qBittorrent's listen port; retrying in 10s" >&2
                    sleep 10
                    continue
                fi

                sleep 45
            done
        '';
    };

    # Fails loudly if renewals stop or if qBittorrent drifts off the assigned
    # port. The timer turns that into a failed unit, so `systemctl --failed`
    # and monitoring notice it even when the logs are quiet.
    portForwardCheck = pkgs.writeShellApplication {
        name = "qbittorrent-portforward-check";
        runtimeInputs = with pkgs; [
            coreutils
            curl
            gnused
            jq
        ];

        text = ''
            api=${api}
            status=${stateDir}/status
            maxAge=180

            if [ ! -r "$status" ]; then
                echo "no status file at $status; no successful renewal yet" >&2
                exit 1
            fi

            port=$(sed -n 's/^port=//p' "$status")
            updated=$(sed -n 's/^updated=//p' "$status")

            case "$port" in
                "" | *[!0-9]*)
                    echo "status file has no valid port:" >&2
                    cat "$status" >&2
                    exit 1
                    ;;
            esac

            case "$updated" in
                "" | *[!0-9]*)
                    echo "status file has no valid timestamp:" >&2
                    cat "$status" >&2
                    exit 1
                    ;;
            esac

            age=$(( $(date +%s) - updated ))
            if [ "$age" -gt "$maxAge" ]; then
                echo "last successful renewal was ''${age}s ago (limit ''${maxAge}s)" >&2
                exit 1
            fi

            current=$(curl --fail --silent --show-error "$api/app/preferences" \
                | jq -r '.listen_port')

            if [ "$current" != "$port" ]; then
                echo "qBittorrent listens on $current but the provider forwarded $port" >&2
                exit 1
            fi

            echo "ok: port $port is forwarded and qBittorrent is listening on it (renewed ''${age}s ago)"
        '';
    };
in
{
    systemd.services.qbittorrent-portforward = {
        description = "ProtonVPN NAT-PMP port forwarding for qBittorrent";
        wantedBy = [ "multi-user.target" ];
        after = [ "torrent.service" "qbittorrent.service" ];
        bindsTo = [ "torrent.service" ];

        serviceConfig = {
            NetworkNamespacePath = "/run/netns/torrent";
            ExecStart = "${portForwarder}/bin/qbittorrent-portforward";
            Restart = "always";
            RestartSec = 5;

            DynamicUser = true;
            RuntimeDirectory = "qbittorrent-portforward";
            NoNewPrivileges = true;
            ProtectSystem = "strict";
            ProtectHome = true;
            PrivateTmp = true;
        };
    };

    systemd.services.qbittorrent-portforward-check = {
        description = "Check that ProtonVPN port forwarding is still working";
        after = [
            "torrent.service"
            "qbittorrent.service"
            "qbittorrent-portforward.service"
        ];

        serviceConfig = {
            Type = "oneshot";
            NetworkNamespacePath = "/run/netns/torrent";
            ExecStart = "${portForwardCheck}/bin/qbittorrent-portforward-check";

            NoNewPrivileges = true;
            ProtectSystem = "strict";
            ProtectHome = true;
            PrivateTmp = true;
        };
    };

    systemd.timers.qbittorrent-portforward-check = {
        description = "Periodically check ProtonVPN port forwarding";
        wantedBy = [ "timers.target" ];
        timerConfig = {
            OnBootSec = "5min";
            OnUnitActiveSec = "5min";
            AccuracySec = "30s";
        };
    };
}
