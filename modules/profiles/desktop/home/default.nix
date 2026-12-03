{ config, lib, ... }:

{
    home.username = "rocco";
    home.homeDirectory = "/home/rocco";

    # Do not change; this controls Home Manager state migrations.
    home.stateVersion = "26.05";

    # nixpkgs' yabridge chainloader locates libyabridge-*.so at runtime by
    # scanning $NIX_PROFILES (see libyabridge-from-nix-profiles.patch). That
    # variable is only exported for login shells, so the systemd user session
    # -- and therefore the Caelestia launcher -- does not have it, and every
    # yabridge-hosted plugin fails with "Could not find 'libyabridge-vst2.so'".
    # Mirror the value from /etc/set-environment here for user services.
    systemd.user.sessionVariables.NIX_PROFILES = lib.concatStringsSep " " [
        "/run/current-system/sw"
        "/nix/var/nix/profiles/default"
        "/etc/profiles/per-user/${config.home.username}"
        "${config.home.homeDirectory}/.local/state/nix/profile"
        "/nix/profile"
        "${config.home.homeDirectory}/.nix-profile"
        "/var/lib/flatpak/exports"
        "${config.home.homeDirectory}/.local/share/flatpak/exports"
    ];

    imports = [
        ./audio
        ./desktop
        ./development
        ./media
        ./shell
        ./theming

        ./symlink.nix
        # NOTE: home-manager modules from flakes are imported by the module that
        # uses them (e.g. sonora in ./media/sonora.nix, caelestia-shell in
        # ./desktop/caelestia.nix, spicetify-nix in ./media/spicetify.nix).
    ];

    programs.home-manager.enable = true;
}
