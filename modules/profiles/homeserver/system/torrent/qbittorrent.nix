# qBittorrent runs on the server, confined to the "torrent" VPN namespace.
# Use its Web UI from the desktop at http://<server-lan-ip>:8080.

{
    config,
    lib,
    pkgs,
    ...
}:

{
    services.qbittorrent = {
        enable = true;

        # Share the download directory with the desktop over NFS using the
        # server's `users` group (gid 100 on both machines).
        group = "users";

        # The Web UI is exposed through the VPN namespace's port mapping,
        # not as a port on the host.
        openFirewall = false;

        webuiPort = 8080;
        torrentingPort = 51413;

        serverConfig = {
            LegalNotice.Accepted = true;

            Preferences = {
                WebUI = {
                    # Listen on the namespace's address (the veth side).
                    Address = config.vpnNamespaces.torrent.namespaceAddress;
                    Port = 8080;
                    Username = "admin";
                    Password_PBKDF2 = "@ByteArray(PemsjjLjg0aKo1V2SMDpfQ==:g9z4wMMNQC2KGlXuVmdE+auaPouqv9GGxORtlFq5MMP1osZfSRJvDMsLDfjxhGFmWvv3k29Nx/v1WUuj50sRYA==)";

                    # No password is set here, so qBittorrent logs a temporary
                    # one on first start: journalctl -u qbittorrent | grep -i password
                    # Set a permanent hash with WebUI.Password_PBKDF2.
                };
            };

            BitTorrent.Session = {
                DefaultSavePath = "/srv/torrents/complete";

                TempPathEnabled = true;
                TempPath = "/srv/torrents/incomplete";

                MaxConnections = 500;
                MaxConnectionsPerTorrent = 100;
                MaxUploads = 50;
                MaxUploadsPerTorrent = 8;

                QueueingSystemEnabled = false;

                # Belt-and-suspenders on top of the network namespace: bind
                # libtorrent's sockets to the WireGuard interface only.
                #
                # vpn-confinement names this interface "${namespace}0", so
                # "torrent" becomes "torrent0". If the tunnel is down or the
                # name ever changes, qBittorrent fails closed (no peer
                # traffic) instead of silently using the host network.
                Interface = "torrent0";
                InterfaceName = "torrent0";
            };
        };
    };

    # Only this service is moved into the VPN namespace. The rest of the
    # server stays on the normal network.
    systemd.services.qbittorrent.vpnConfinement = {
        enable = true;
        vpnNamespace = "torrent";
    };

    # Keep new downloads group-writable so the desktop can manage them too.
    systemd.services.qbittorrent.serviceConfig.UMask = "0002";

    systemd.tmpfiles.rules = [
        "d /srv/torrents 2775 qbittorrent users -"
    ];
}
