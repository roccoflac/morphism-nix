{ pkgs, config, ... }:

let
  iconTheme = "Papirus-Dark";
  microThemed = pkgs.writeShellScriptBin "micro-themed" ''...'';
in
{
  programs.caelestia.cli.settings.theme.iconTheme = "Papirus-Dark";

  dconf.settings = {
    "org/gnome/desktop/interface" = {
      color-scheme = "prefer-dark";
    };
  };

  xdg.desktopEntries.micro = {
    name = "Micro";
    genericName = "Text Editor";
    comment = "Edit text files in a terminal";
    icon = "micro";
    type = "Application";
    exec = "${microThemed}/bin/micro-themed %F";
    terminal = false;
    startupNotify = false;

    categories = [
      "Utility"
      "TextEditor"
      "Development"
    ];

    mimeType = [
      "text/plain"
      "text/x-chdr"
      "text/x-csrc"
      "text/x-c++hdr"
      "text/x-c++src"
      "text/x-java"
      "text/x-dsrc"
      "text/x-pascal"
      "text/x-perl"
      "text/x-python"
      "application/x-php"
      "application/x-httpd-php3"
      "application/x-httpd-php4"
      "application/x-httpd-php5"
      "application/xml"
      "text/html"
      "text/css"
      "text/x-sql"
      "text/x-diff"
    ];
  };

  gtk = {
    enable = true;

    gtk3.bookmarks = [
      "file://${config.home.homeDirectory}/.config .config"
      "file://${config.home.homeDirectory}/Projects Projects"
      "file:///etc/nixos nixos"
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

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 16;
  };
}
