{ pkgs, ... }:

{
    networking.networkmanager.enable = true;

    services.logind.settings.Login.HandleLidSwitchExternalPower = "ignore";
    services.logind.settings.Login.HandleLidSwitch = "ignore";

    programs.git.enable = true;

    environment.systemPackages = with pkgs; [
        gh
    ];
}
