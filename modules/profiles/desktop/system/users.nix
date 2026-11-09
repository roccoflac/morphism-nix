{ pkgs, ... }:

# User accounts. The interactive shell configuration itself lives on the
# Home Manager side (modules/profiles/desktop/home/shell/fish.nix); this only enables the
# shell system-wide and assigns it.

{
    programs.fish.enable = true;

    users.users.rocco = {
        isNormalUser = true;
        description = "rocco";
        shell = pkgs.fish;
        extraGroups = [
            "networkmanager"
            "wheel"
            "audio"
            "video"
            "render"
            "i2c"
        ];
    };

    # let reaper read the cpu latency
    services.udev.extraRules = ''
        KERNEL=="cpu_dma_latency", OWNER="root", GROUP="audio", MODE="0660"
    '';
}
