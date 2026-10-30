{ config, ... }:

# not imported intentionally, still figuring it out.
{
    services.btrfs.autoScrub = {
        enable = true;
        interval = "monthly";
        fileSystems = [ "/" ];
    };
}
