# zram swap is just used as a safety net.

{
    zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 30;
        priority = 10;
    };
}
