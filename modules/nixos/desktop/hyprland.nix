{ pkgs, ... }:

{
    programs.hyprland = {
        enable = true;
        withUWSM = true;
        xwayland.enable = true;
    };

    environment.sessionVariables.NIXOS_OZONE_WL = "1";

    xdg.terminal-exec = {
        enable = true;
        settings.default = [ "foot.desktop" ];
    };

    xdg.portal = {
        enable = true;
        config.common.default = [
            "hyprland"
            "gtk"
        ];

        extraPortals = with pkgs; [
            xdg-desktop-portal-hyprland
            xdg-desktop-portal-gtk
        ];
    };
}
