{ pkgs, ... }:

# Small CLI utilities that don't warrant their own file.

{
    home.packages = with pkgs; [
        fastfetch

        psmisc
        jq
        yq
        libnotify
    ];

    programs.eza = {
        enable = true;
        enableFishIntegration = true;
        git = true;
        icons = "auto";
    };

    programs.ripgrep = {
        enable = true;
    };

    programs.bat = {
        enable = true;
    };

    programs.bottom = {
        enable = true;

        settings = {
            processes = {
                columns = [
                    "Name"
                    "CPU%"
                    "Mem%"
                ];
                default_grouped = true;
                default_tree = false;
                default_memory_value = true;
                get_threads = false;
                default_sort = "CPU%";
                sort_order = "Descending";
            };

            flags = {
                basic = true;
                rate = "2s";
            };
        };
    };
}
