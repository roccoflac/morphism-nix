{ pkgs, ... }:

let
    # Package definition lives in packages/ so it can be reused outside this
    # host profile. Do not call it pkgs.nest: nixpkgs already has an unrelated
    # `nest` (the NEST neural simulator).
    nest-filemanager = pkgs.callPackage ../../../packages/nest-filemanager.nix { };
in
{
    environment.systemPackages = [ nest-filemanager ];

    # Expose Nest's xdg-desktop-portal FileChooser backend. Selecting it is
    # left to Nest's own "set as default file manager" action, which writes a
    # per-user portals.conf, or can be done here explicitly:
    # xdg.portal.config.common."org.freedesktop.impl.portal.FileChooser" = [ "nest" "gtk" ];
    xdg.portal.extraPortals = [ nest-filemanager ];

    # Optional: make Nest the default handler when opening directories.
    # xdg.mime.defaultApplications."inode/directory" = "dev.nest.FileManager.desktop";
}
