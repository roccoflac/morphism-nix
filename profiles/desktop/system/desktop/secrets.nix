{ pkgs, ... }:

{
    services.dbus.enable = true;
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.login.enableGnomeKeyring = true;

    programs.seahorse.enable = true;

    environment.systemPackages = with pkgs; [
        libsecret
    ];
}
