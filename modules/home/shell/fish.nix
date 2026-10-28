{
    # NOTE: interactiveShellInit cats ~/.local/state/caelestia/sequences.txt —
    # part of the Caelestia integration (boot-trap escape sequences for the
    # Airlock greeter / theme sync). Related: desktop/caelestia.nix and
    # modules/nixos/greeter/airlock.nix.
    programs.fish = {
        enable = true;
        interactiveShellInit = ''
            set fish_greeting

            cat ~/.local/state/caelestia/sequences.txt 2> /dev/null

        '';
        shellAliases = {
            nix-switch = "sudo nixos-rebuild switch --flake /etc/nixos#nixos";
            nix-update = "sudo nix flake update --flake /etc/nixos && sudo nixos-rebuild switch --flake /etc/nixos#nixos";
            nix-clean = "sudo nix-collect-garbage -d";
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
