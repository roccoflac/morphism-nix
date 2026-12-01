{ pkgs, ... }:

# Boot, bootloader, kernel and kernel tuning. Everything under the `boot.*`
# tree lives here, including the sysctl block (one cohesive kernel-tuning unit).

{
    boot.kernelPackages = pkgs.linuxPackages_zen; # pkgs.linuxPackages; # pkgs.linuxPackages_zen;

    boot.loader = {
        systemd-boot.enable = false;
        timeout = 3;
        efi.canTouchEfiVariables = true;

        limine = {
            enable = true;
            efiSupport = true;
            efiInstallAsRemovable = true;
        };
    };

    boot.kernel.sysctl = {
        "vm.max_map_count" = 1048576;
        "fs.inotify.max_user_watches" = 524288;
        "vm.swappiness" = 10;
        "fs.file-max" = 524288;
        "net.core.netdev_max_backlog" = 5000;
        "fs.inotify.max_user_instances" = 1024;
        "net.core.default_qdisc" = "fq";
        "net.ipv4.tcp_congestion_control" = "bbr";
        "vm.dirty_background_ratio" = 5;
        "vm.dirty_ratio" = 10;
    };

    boot.tmp.cleanOnBoot = true;
}
