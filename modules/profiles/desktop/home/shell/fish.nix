{
    # NOTE: interactiveShellInit cats ~/.local/state/caelestia/sequences.txt —
    # part of the Caelestia integration (boot-trap escape sequences for the
    # Airlock greeter / theme sync). Related: desktop/caelestia.nix and
    # modules/profiles/desktop/system/greeter/airlock.nix.
    programs.fish = {
        enable = true;

        # only alias these replacement tools on interactive shells, so it
        # doesn't break scripts. i need to find a cleaner way to do this,
        # currently if alias = cat is before cat ~/local... it breaks theming.
        # alias cat='bat -p'

        interactiveShellInit = ''
            set fish_greeting

            cat ~/.local/state/caelestia/sequences.txt 2> /dev/null
        '';

        shellAliases = {
            nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#desktop";
            nix-update = "nix flake update --flake /etc/nixos";
            nix-clean = "sudo nix-collect-garbage -d && sudo nix-store --optimise";

            nfs-refresh = "sudo systemctl reset-failed srv.mount srv.automount && sudo systemctl restart srv.automount";
            yabridge-reaper = "YABRIDGE_DEBUG_FILE=/tmp/yabridge.log YABRIDGE_DEBUG_LEVEL=2 reaper";

            bat = "bat -p";
        };

        functions = {
            ytaudio = {
                body = ''yt-dlp -f "ba/best" -x --embed-thumbnail --embed-metadata $argv'';
            };

            ytvideo = {
                body = "yt-dlp -f 'bv*+ba/best' --merge-output-format mkv --embed-thumbnail --embed-metadata $argv";
            };

            fish_prompt = {
                body = ''
                    set_color blue; printf '%s' $USER
                    set_color white; printf '@'
                    set_color red; printf '%s' $hostname
                    set_color green; printf ' %s ' (prompt_pwd)
                    set_color white; printf '$ '
                    set_color normal
                '';
            };
        };
    };
}
