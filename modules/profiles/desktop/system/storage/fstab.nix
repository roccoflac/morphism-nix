{
    fileSystems."/mnt/ssd" = {
        device = "/dev/disk/by-uuid/c846c66c-d239-4fdd-9557-dc1f6f41bd9d";
        fsType = "ext4";
        options = [
            "defaults"
            "nofail"
            "x-gvfs-show"
            "x-gvfs-name=SSD"
        ];
    };
}
