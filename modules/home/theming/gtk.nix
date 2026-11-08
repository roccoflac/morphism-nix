{ pkgs, config, ... }:

# GTK/Cursor/D-Bus theming. App-specific theming lives with the app
# (e.g. Caelestia icon theme in desktop/caelestia.nix, micro editor in
# desktop/micro.nix).

let
    iconTheme = "Papirus-Dark";
in
{
    # dconf.settings = {
    #   "org/gnome/desktop/interface" = {
    #     color-scheme = "prefer-dark";
    #   };
    # };

    gtk = {
        enable = true;

        gtk3.bookmarks = [
            "file://${config.home.homeDirectory}/.config .config"
            "file://${config.home.homeDirectory}/Projects Projects"
            "file:///etc/nixos nixos"
            "file://${config.home.homeDirectory}/.local/share/bottles/bottles"
            "file:/// /"
        ];

        theme = {
            name = "adw-gtk3-dark";
            package = pkgs.adw-gtk3;
        };

        iconTheme = {
            name = iconTheme;
            package = pkgs.papirus-icon-theme;
        };

        # gtk3.extraConfig = {
        #   gtk-application-prefer-dark-theme = 1;
        # };

        # gtk4.extraConfig = {
        #   gtk-application-prefer-dark-theme = 1;
        # };
    };
}
