{ inputs, ... }:

let
    # Upstream master, pinned by flake.lock. A stable name keeps sourceRoot
    # deterministic.
    yabridgeSrc = inputs.yabridge-src // {
        name = "source";
    };
in
final: prev:

{
    yabridge = prev.yabridge.overrideAttrs (old: {
        src = yabridgeSrc;

        # Remove the obsolete patch that fails against upstream master.
        # Retain NixOS-specific dependency and chainloader patches.
        patches = builtins.filter (
            patch: builtins.baseNameOf (toString patch) != "libyabridge-drop-32-bit-support.patch"
        ) old.patches;
    });

    # nixpkgs' yabridgectl assumes the crate lives in tools/yabridgectl.
    # Upstream moved the Rust workspace to the repo root (230330d), so the
    # Cargo.lock is now at the top level and the patches need -p1.
    yabridgectl = prev.yabridgectl.overrideAttrs (_: {
        src = yabridgeSrc;
        sourceRoot = yabridgeSrc.name;
        patchFlags = [ "-p1" ];
        cargoHash = "sha256-WQ90IAyoUEDRf/N3XQPSSwZ/Lrtne1Tk6otFPKpA7Ik=";
    });
}
