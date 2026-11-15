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
                else
                    echo "failed to set qBittorrent's listen port; retrying in 10s" >&2
                    sleep 10
                    continue
                fi

                sleep 45
            done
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
            NoNewPrivileges = true;
            ProtectSystem = "strict";
            ProtectHome = true;
            PrivateTmp = true;
        };
    };
}
