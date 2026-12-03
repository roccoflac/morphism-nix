# Not imported yet; still being evaluated.

{
    services.btrfs.autoScrub = {
        enable = true;
        interval = "monthly";
        fileSystems = [ "/" ];
    };
}
