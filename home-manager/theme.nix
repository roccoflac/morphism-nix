{ pkgs, ... }:

let
  microThemed = pkgs.writeShellScriptBin "micro-themed" ''
    exec ${pkgs.foot}/bin/foot \
      -e ${pkgs.fish}/bin/fish -ic \
      '${pkgs.micro}/bin/micro $argv' "$@"
  '';
in
{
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

    # theme = {
    #   name = "Everforest-Dark";
    #   package = pkgs.everforest-gtk-theme;
    # };

    iconTheme = {
      name = "Papirus";
      package = pkgs.papirus-icon-theme;
    };

    cursorTheme = {
      name = "Bibata-Modern-Ice";
      package = pkgs.bibata-cursors;
    };

    gtk3.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };

    gtk4.extraConfig = {
      gtk-application-prefer-dark-theme = 1;
    };
  };


  # xdg.configFile = {
  #   "gtk-4.0/gtk.css".source =
  #     "${pkgs.everforest-gtk-theme}/share/themes/Everforest-Dark/gtk-4.0/gtk.css";
  #   "gtk-4.0/gtk-dark.css".source =
  #     "${pkgs.everforest-gtk-theme}/share/themes/Everforest-Dark/gtk-4.0/gtk-dark.css";
  #   "gtk-4.0/assets".source =
  #     "${pkgs.everforest-gtk-theme}/share/themes/Everforest-Dark/gtk-4.0/assets";
  # };

  home.pointerCursor = {
    enable = true;
    gtk.enable = true;
    x11.enable = true;
    name = "Bibata-Modern-Ice";
    package = pkgs.bibata-cursors;
    size = 16;
  };
}
