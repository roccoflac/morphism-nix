{ pkgs, ... }:

# Secrets / keyring stack: gnome-keyring (system + PAM unlock), Seahorse as
# its front-end, and the libsecret client library.

{
    services.dbus.enable = true;
    services.gnome.gnome-keyring.enable = true;
    security.pam.services.login.enableGnomeKeyring = true;

    programs.seahorse.enable = true;

    environment.systemPackages = with pkgs; [
        libsecret
    ];
}
