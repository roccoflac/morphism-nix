{ inputs, ... }:

{
    imports = [
        inputs.reaper-flake.homeModules.reaper
    ];

    programs.reaper = {
        enable = true;

        extensions = {
            reapack = {
                enable = true;
                addDefaultRepositories = true;

                repositories = [
                    {
                        name = "Reapertips";
                        url = "https://github.com/Reapertips/ReaScripts/raw/master/index.xml";
                        installNewPackages = "manual";
                    }
                    {
                        name = "SMB";
                        url = "https://raw.githubusercontent.com/sakhnovkrg/ReaperSMBReapack/main/index.xml";
                        installNewPackages = "manual";
                    }
                    {
                        name = "FTC Tools";
                        url = "https://raw.githubusercontent.com/iliaspoulakis/Reaper-Tools/master/index.xml";
                        installNewPackages = "manual";
                    }
                ];

                packages = [
                    {
                        repository = "ReaTeam Extensions";
                        category = "API";
                        name = "js_ReaScriptAPI.ext";
                    }
                    # {
                    #     repository = "ReaTeam Extensions";
                    #     category = "API";
                    #     name = "js_ReaScriptAPI.ext";
                    # }
                ];
            };
        };
        theme = {
            active = "Reapertips Theme.ReaperThemeZip";
            colorThemes = [ ];
            packages = [
                inputs.packages.${pkgs.system}.reapertips-theme
            ];
        };

        swell.colortheme = {
            enable = true;
            preset = reaperFlake.packages.${pkgs.system}.reapertips-theme;
        };
    };
}
