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
      fish_prompt = {
        body = ''
          set_color blue
          echo -n (whoami)
          set_color white
          echo -n '@'
          set_color red
          echo -n $hostname
          echo -n ' '
          set_color green
          echo -n (prompt_pwd)
          echo -n ' '
          set_color white
          echo -n '$ '
          set_color normal
        '';
      };
    };
  };
}
