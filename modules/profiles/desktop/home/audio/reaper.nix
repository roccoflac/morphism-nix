{ pkgs, config, ... }:

let
    # nix-ld's library bundle, exposed to REAPER so community extensions and
    # plug-ins can find libs that are not in their own RPATHs.
    nixLdLibraries = pkgs.runCommand "nix-ld-libraries" { } ''
        mkdir -p $out
        ln -s /run/current-system/sw/share/nix-ld/lib $out/lib
    '';
in

{
    programs.reaper = {
        enable = true;

        configPath = "${config.xdg.configHome}/REAPER";

        # Order matters: REAPER dlopens libjack.so, and the nix-ld bundle
        # contains JACK2's libjack. Put PipeWire's libjack first so REAPER
        # talks to PipeWire instead of looking for a standalone JACK server.
        packages = [
            pkgs.pipewire.jack
            nixLdLibraries
        ];

        experimental.swell-wayland.enable = false;

        extensions = {
            sws.enable = true;

            reapack = {
                enable = true;

                repositories = [
                    {
                        name = "ReaFruit";
                        url = "https://reafruit-reapack.pages.dev/index.xml";
                        installNewPackages = "manual";
                    }
                    {
                        name = "Reapertips";
                        url = "https://github.com/Reapertips/ReaScripts/raw/master/index.xml";
                        installNewPackages = "manual";
                    }
                    {
                        name = "FTC Tools";
                        url = "https://raw.githubusercontent.com/iliaspoulakis/Reaper-Tools/master/index.xml";
                        installNewPackages = "manual";
                    }
                    {
                        name = "DSP to JSFX";
                        url = "https://github.com/chmaha/DSP-Ports-JSFX/raw/main/index.xml";
                        installNewPackages = "manual";
                    }
                ];

                installNewPackagesWhenSynchronizing = false;
                promptToUninstallObsoletePackages = true;
                enablePrereleasesGlobally = false;
            };
        };

        # swell.colortheme = {
        #     enable = true;
        #     # Standalone alternatives are realinux-dark-swell-theme and
        #     # realinux-light-swell-theme. Reapertips is selected here because its
        #     # palette is authored to match the active Reapertips theme.
        #     preset = packages.${pkgs.system}.reapertips-theme;
        # };
    };

    xdg.desktopEntries.cockos-reaper = {
        name = "REAPER";
        genericName = "Digital Audio Workstation";
        comment = "REAPER";
        exec = "reaper %F";
        icon = "cockos-reaper";
        terminal = false;

        categories = [
            "Audio"
            "Video"
            "AudioVideo"
            "AudioVideoEditing"
            "Recorder"
        ];

        mimeType = [
            "application/x-reaper-project"
            "application/x-reaper-project-backup"
            "application/x-reaper-theme"
        ];

        settings = {
            StartupWMClass = "REAPER";
        };
    };
}
