# not imported intentionally, still thinking about this.

{
    services.btrfs.autoScrub = {
        enable = true;
        interval = "monthly";
        fileSystems = [ "/" ];
    };
}
