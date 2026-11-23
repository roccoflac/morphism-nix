{ pkgs, ... }:

{

    services.envfs.enable = true;

    programs.nix-ld = {
        enable = true;

        # A bulletproof library bundle for audio & GUI plugins
        libraries = with pkgs; [
            # Core system
            stdenv.cc.cc.lib
            zlib
            zstd
            glib
            glibc
            zlib
            libelf
            openssl

            # Graphics & Windowing (X11, Wayland, OpenGL)
            libGL
            libva
            libx11
            libxcomposite
            libxcursor
            libxdamage
            libxext
            libxfixes
            libxi
            libxinerama
            libxrandr
            libxrender
            libxscrnsaver
            libxtst
            libxcb
            libxshmfence
            libxxf86vm
            wayland

            # Sound, Networking & Compression
            pipewire
            alsa-lib
            libjack2
            libpulseaudio
            curl
            openssl
            libssh
            bzip2
            libxml2
            acl
            attr
            libsodium
            util-linux
            xz
            systemd

            # Modern GUI Windowing & Keyboard maps (Crucial for CLAP)
            libxkbcommon
            xcbutilkeysyms
            xcbutilwm
            xcbutilimage
            xcbutilrenderutil

            # Core Graphics Rendering & Fonts
            gtk3
            pango
            cairo
            gdk-pixbuf
            atk
            fontconfig
            freetype
            pkgsi686Linux.freetype
            dbus
            icu
            libglvnd

            webkitgtk_4_1
            libsoup_3
            glib-networking
            harfbuzz
            at-spi2-atk
            at-spi2-core
            nss
            nspr
            cups
            libdrm
            mesa
            expat
            libgbm
            libdrm
        ];
    };

    systemd.tmpfiles.rules = [
        "L+ /lib/ld-linux.so.2 - - - - ${pkgs.pkgsi686Linux.glibc}/lib/ld-linux.so.2"
    ];
}
