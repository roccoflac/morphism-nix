# WireGuard namespace that qBittorrent is confined to.
#
# Everything else on the host keeps using the normal network stack.
# The WireGuard config must exist on the server and contain a [Interface]
# section with Address and DNS set (wg-quick style).

{
    inputs,
    config,
    lib,
    pkgs,
    ...
}:

let
    # The namespace firewall starts with a DROP policy and is rebuilt from
    # scratch every time torrent-up runs. Allow inbound peer traffic on the
    # WireGuard interface after each rebuild.
    allowInbound = pkgs.writeShellScript "torrent-allow-inbound" (
        ''
            ${pkgs.iproute2}/bin/ip netns exec torrent \
                ${pkgs.iptables}/bin/iptables -A INPUT -i torrent0 -j ACCEPT
        ''
        + lib.optionalString config.networking.enableIPv6 ''
            ${pkgs.iproute2}/bin/ip netns exec torrent \
                ${pkgs.iptables}/bin/ip6tables -A INPUT -i torrent0 -j ACCEPT
        ''
    );
in
{
    imports = [
        inputs.vpn-confinement.nixosModules.default
    ];

    # Namespace names are limited to 7 characters.
    vpnNamespaces.torrent = {
        enable = true;

        # Download this from your VPN provider (ProtonVPN, in this case) and
        # keep it root-owned with mode 0600. It must not live in the Nix store.
        wireguardConfigFile = "/var/lib/wireguard/wg-CH-860.conf";

        # Hosts/subnets allowed to reach the namespace through the bridge.
        # This is the LAN the desktop is on, and is needed for the Web UI's
        # replies to get back to it.
        allowedIngress = [
            "192.168.1.0/24"
        ];

        # Publish qBittorrent's Web UI (8080) on the host's LAN address.
        # Packets arriving on that port are forwarded into the namespace
        # instead of being handled by the host. Don't open it in the host
        # firewall.
        portMappings = [
            {
                from = 8080;
                to = 8080;
                protocol = "tcp";
            }
        ];
    };

    # The VPN namespace is the only thing on the host that handles peer
    # traffic. ProtonVPN assigns the forwarded port dynamically, so a fixed
    # allow-list cannot cover it: accept new inbound connections on the
    # WireGuard interface instead. The namespace runs qBittorrent.
    #
    # ExecStartPost only runs on start, but `systemctl reload torrent` (used
    # by nixos-rebuild switch) runs torrent-up, which flushes the namespace
    # firewall. Append the same rule to ExecReload so it survives reloads.
    systemd.services.torrent.serviceConfig = {
        ExecStartPost = allowInbound;
        ExecReload = lib.mkAfter [ allowInbound ];
    };

    # Create the secret directory if it doesn't exist yet.
    systemd.tmpfiles.rules = [
        "d /var/lib/wireguard 0700 root root -"
    ];
}
