# zram swap as an OOM safety net.

{
    zramSwap = {
        enable = true;
        algorithm = "zstd";
        memoryPercent = 50;
        priority = 100;
    };
}
