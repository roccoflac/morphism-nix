# Mount the homeserver's /srv share on the desktop.
#
# The automount unit means the desktop boots fine when the server is off, and
# only tries to mount when something accesses /srv. `soft` keeps a dead server
# from hanging file browsers indefinitely.

{
    config,
    lib,
    pkgs,
    ...
}:

{
    boot.supportedFilesystems = [ "nfs" ];

    fileSystems."/srv" = {
        # Replace "homeserver" with a static IP or DNS name if your router does
        # not resolve the server's hostname.
        device = "homeserver:/srv";
        fsType = "nfs";

        options = [
            "nfsvers=4.2"
            "soft"
            "timeo=100"
            "retrans=2"
            "_netdev"
            "nofail"
            "x-systemd.automount"
            "x-systemd.idle-timeout=600"
            "x-systemd.mount-timeout=10"
        ];
    };
}
