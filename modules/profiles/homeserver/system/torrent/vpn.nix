# WireGuard namespace that only qBittorrent is confined to.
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

{
    imports = [
        inputs.vpn-confinement.nixosModules.default
    ];

    # Namespace names are limited to 7 characters.
    vpnNamespaces.torrent = {
        enable = true;

        # Download this from your VPN provider (ProtonVPN, in this case) and
        # keep it root-owned with mode 0600. It must not live in the Nix store.
        wireguardConfigFile = "/var/lib/wireguard/wireguard-protonvpn-CH-1011.conf";

        # Hosts/subnets allowed to reach the namespace through the bridge.
        # This is the LAN the desktop is on, and is needed for the Web UI's
        # replies to get back to it.
        accessibleFrom = [
            "192.168.1.0/24"
        ];

        # Publish the qBittorrent Web UI on the host's LAN address. Packets
        # arriving on port 8080 are forwarded into the namespace instead of
        # being handled by the host. Don't open 8080 in the host firewall.
        portMappings = [
            {
                from = 8080;
                to = 8080;
                protocol = "tcp";
            }
        ];

        # Incoming torrent connections arrive through the VPN tunnel, so allow
        # them inside the namespace only. This only helps if your VPN provider
        # supports port forwarding.
        openVPNPorts = [
            {
                port = 51413;
                protocol = "both";
            }
        ];
    };

    # Create the secret directory if it doesn't exist yet.
    systemd.tmpfiles.rules = [
        "d /var/lib/wireguard 0700 root root -"
    ];
}
