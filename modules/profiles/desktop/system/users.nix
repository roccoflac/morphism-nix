{ pkgs, ... }:

# User accounts. The shell configuration lives on the Home Manager side
# (modules/profiles/desktop/home/shell/fish.nix); this enables the shell
# system-wide and assigns it.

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
}
