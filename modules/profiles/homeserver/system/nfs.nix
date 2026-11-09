# Export /srv (including torrent downloads) over NFS to the home LAN.
#
# NFSv4 is used, so only port 2049 needs to be reachable; rpcbind/mountd/
# statd do not need to be exposed. The export is restricted to the LAN.

{
    config,
    lib,
    pkgs,
    ...
}:

{
    services.nfs.server = {
        enable = true;

        # Create the exported path on boot if it does not exist.
        createMountPoints = true;

        exports = {
            "/srv" = {
                "192.168.1.0/24" = [
                    "rw"
                    "sync"
                    "no_subtree_check"
                ];
            };
        };
    };

    networking.firewall.allowedTCPPorts = [ 2049 ];
    networking.firewall.allowedUDPPorts = [ 2049 ];

    # Make the share writable by the `users` group (gid 100 on both hosts).
    # The setgid bit makes new entries inherit the `users` group.
    systemd.tmpfiles.rules = [
        "d /srv 2775 root users -"
    ];
}
