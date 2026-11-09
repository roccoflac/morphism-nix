# move this to server eventually

{
    services.qbittorrent = {
        enable = true;
        openFirewall = true;
        webuiPort = 8080;
        user = "qbittorrent";
        group = "qbittorrent";

        serverConfig = {
            LegalNotice = {
                Accepted = true;
            };
        };
    };

    users.users.qbittorrent = {
        isSystemUser = true;
        group = "qbittorrent";
        home = "/var/lib/qbittorrent";
        createHome = true;
    };

    users.groups.qbittorrent = { };
}
