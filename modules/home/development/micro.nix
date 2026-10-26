{ pkgs, ... }:

# Micro editor + its desktop entry.
#
# NOTE: the `micro-themed` wrapper below is a placeholder — its script body
# is literally `...` (lost content in the original AI-assisted config). The
# desktop entry therefore does nothing useful when launched. Kept verbatim;
# replace the script body if desktop-launched micro is ever needed.

let
  microThemed = pkgs.writeShellScriptBin "micro-themed" ''...'';
in
{
  programs.micro = {
    enable = true;
    settings = {
      "colorscheme" = "simple";
      "truecolor" = "on";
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
}
