{ pkgs, ... }:

{

    services.envfs.enable = true;

    programs.nix-ld = {
        enable = true;

        # A bulletproof library bundle for audio & GUI plugins
        libraries = with pkgs; [
            # Core system & compilers
            stdenv.cc.cc.lib
            glib
            glibc
            zlib
            openssl

            # Audio system pipelines
            alsa-lib
            libjack2
            pipewire

            # Modern GUI Windowing & Keyboard maps (Crucial for CLAP)
            libxkbcommon
            xcbutilkeysyms
            xcbutilwm
            xcbutilimage
            xcbutilrenderutil

            # Core Graphics Rendering & Fonts
            gtk3
            libGL
            libglvnd
            fontconfig
            freetype
            pkgsi686Linux.freetype
            cairo
            pango
            gdk-pixbuf
            atk

            # Legacy X11 fallbacks
            libx11
            libxext
            libxcursor
            libxrandr
            libxinerama
            libxi
            libxrender
            libxcb
        ];
    };

    systemd.tmpfiles.rules = [
        "L+ /lib/ld-linux.so.2 - - - - ${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2"
    ];
}
