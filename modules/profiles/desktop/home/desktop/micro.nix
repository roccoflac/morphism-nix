{ pkgs, ... }:

# Micro editor + its desktop entry.
#
# The `micro-themed` wrapper launches micro inside foot via interactive fish
# (so files passed through the desktop entry arrive as $argv, and you drop
# onto a fish prompt when micro exits). Body restored verbatim from git
# history (8ce6796) after commit 8edcaac had clobbered it to a placeholder.

let
    microThemed = pkgs.writeShellScriptBin "micro-themed" ''
        exec ${pkgs.foot}/bin/foot \
                -e ${pkgs.fish}/bin/fish -ic \
                '${pkgs.micro}/bin/micro $argv' "$@"
    '';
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
