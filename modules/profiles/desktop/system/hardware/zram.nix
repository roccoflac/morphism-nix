# zram swap as an OOM safety net.

{
    zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 30;
        priority = 10;
    };
}
