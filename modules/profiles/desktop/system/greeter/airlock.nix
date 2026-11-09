{ pkgs, inputs, ... }:

# Astra Airlock greeter packaging.
#
# Airlock is a quickshell-based greeter built from the astra-airlock flake.
# Three deliberate workarounds live here (do not "simplify" them away):
#
#   1. Upstream's Nix derivation is broken (undefined `version` variable,
#      non-numeric CMake project VERSION) — fixed by the local patches in
#      ./patches/.
#   2. Airlock's QML imports modules (M3Shapes, Caelestia.*) that its
#      derivation never adds to the QML import path, so quickshell fails
#      with "module ... is not installed" and greetd restart-loops. We
#      wrap the binary with QML2_IMPORT_PATH pointing at m3shapes and the
#      caelestia-shell quickshell plugin.
#   3. `astra-airlock --sync` shells out to
#      `python3 -c "from caelestia.utils.scheme import get_scheme"`, so the
#      wrapped binary needs python3 on PATH and Caelestia's site-packages
#      on PYTHONPATH.
#
# The greetd module below passes this package as the greeter; sudo NOPASSWD
# rules let the running Caelestia shell trigger `astra-airlock --sync`
# (it re-applies the Material You scheme) after wallpaper changes — the
# caelestia hook is configured in
# modules/profiles/desktop/home/desktop/caelestia.nix.

let
    system = pkgs.stdenv.hostPlatform.system;

    astra-airlock-src = pkgs.applyPatches {
        name = "astra-airlock-src";
        src = inputs.astra-airlock.outPath;
        patches = [
            ./patches/astra-airlock-version.patch
            ./patches/astra-airlock-sessions.patch
        ];
    };

    m3shapes = inputs.caelestia-shell.inputs.m3shapes.packages.${system}.default;
    caelestiaPlugin = inputs.caelestia-shell.packages.${system}.caelestia-shell.plugin;
    qtQmlPrefix = pkgs.qt6.qtbase.qtQmlPrefix;

    caelestiaPythonPath = pkgs.lib.concatStringsSep ":" (
        map (p: "${p}/${pkgs.python3.sitePackages}") [
            pkgs.caelestia-cli
            pkgs.python3Packages.materialyoucolor
            pkgs.python3Packages.pillow
        ]
    );

    astra-airlock =
        (pkgs.callPackage "${astra-airlock-src}/nix" {
            m3shapes = inputs.astra-airlock.inputs.m3shapes;
            quickshell = inputs.astra-airlock.inputs.quickshell.packages.${system}.default;
        }).overrideAttrs
            (old: {
                postInstall = (old.postInstall or "") + ''
                    wrapProgram $out/bin/astra-airlock \
                            --prefix PATH : ${pkgs.lib.makeBinPath [ pkgs.python3 ]} \
                            --prefix PYTHONPATH : "${caelestiaPythonPath}" \
                            --prefix QML2_IMPORT_PATH : "${m3shapes}/${qtQmlPrefix}" \
                            --prefix QML2_IMPORT_PATH : "${caelestiaPlugin}/${qtQmlPrefix}"
                '';
            });
in
{
    services.greetd = {
        enable = true;
        astraAirlock = {
            enable = true;
            compositor = "cage";
            package = astra-airlock;
        };
    };

    # The upstream greetd module only uses the package for the greeter session;
    # it does not install it, so expose it for `astra-airlock --sync`.
    environment.systemPackages = [ astra-airlock ];

    # security.sudo.extraRules = [
    #     {
    #         users = [ "rocco" ];
    #         commands = [
    #             {
    #                 command = "/run/current-system/sw/bin/astra-airlock -s";
    #                 options = [ "NOPASSWD" ];
    #             }
    #             {
    #                 command = "/run/current-system/sw/bin/astra-airlock --sync";
    #                 options = [ "NOPASSWD" ];
    #             }
    #         ];
    #     }
    # ];

    users.users.greeter.extraGroups = [
        "video"
        "render"
        "input"
    ];
}
