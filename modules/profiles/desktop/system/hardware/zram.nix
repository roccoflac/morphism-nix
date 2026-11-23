# i only use zram as a backup to prevent ooms, i dont like to use too much.

{
    zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 30;
        priority = 10;
    };
}
