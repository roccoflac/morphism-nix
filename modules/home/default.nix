{
    home.username = "rocco";
    home.homeDirectory = "/home/rocco";
    home.stateVersion = "26.05";

    imports = [
        ./shell
        ./development
        ./desktop
        ./media
        ./audio
        ./theming

        ./apps.nix
        ./symlink.nix
        # NOTE: home-manager modules from flakes are imported by the module that
        # uses them (e.g. sonora in ./media/sonora.nix, caelestia-shell in
        # ./desktop/caelestia.nix, spicetify-nix in ./media/spicetify.nix).
    ];

    programs.home-manager.enable = true;
}
