{ pkgs, config, lib, ... }:

let
    wineJuce8 = pkgs."wine-juce8-11.20";
    runnerDir = "${config.xdg.dataHome}/bottles/runners/wine-juce8-11.20";
in

{
    # Expose the custom Wine 11.20 Staging + JUCE 8 fixes build to Bottles as
    # a runner. Bottles renames winemenubuilder.exe to .lock inside every
    # runner directory, so a direct symlink to the read-only Nix store fails
    # with EROFS. Instead, materialize a writable symlink farm: directories
    # are real/writable and files point at the Nix store, letting Bottles lock
    # winemenubuilder without touching the immutable derivation. Keep it out
    # of home.packages/systemPackages so it is not put on PATH and cannot
    # affect the existing Wine-9.21/Wine-Latest bottles.
    home.activation.installWineJuce8Runner = lib.hm.dag.entryAfter [ "linkGeneration" ] ''
        runner_dir=${lib.escapeShellArg runnerDir}

        if [ -e "$runner_dir" ] || [ -L "$runner_dir" ]; then
            $DRY_RUN_CMD rm -rf -- "$runner_dir"
        fi
        $DRY_RUN_CMD mkdir -p "$runner_dir"
        $DRY_RUN_CMD ${pkgs.lndir}/bin/lndir -silent ${lib.escapeShellArg "${wineJuce8}"} "$runner_dir"
    '';
}
