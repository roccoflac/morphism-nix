# { config, pkgs, ... }:

{
    environment.shellAliases = {
        nix-switch = "git pull && sudo nixos-rebuild switch --flake /etc/nixos#homeserver";
        nix-update = "nix flake update --flake /etc/nixos";
        nix-clean = "sudo nix-collect-garbage -d && sudo nix-store --optimise";

        battery = "cat /sys/class/power_supply/BAT0/capacity";

    };
}
