{ inputs, ... }:

final: prev:

{
    yabridge = prev.yabridge.overrideAttrs (old: {
        # Use upstream master, pinned by flake.lock
        src = inputs.yabridge-src // {
            name = "source";
        };

        # Remove the obsolete patch that fails against upstream master.
        # Retain NixOS-specific dependency and chainloader patches.
        patches = builtins.filter (
            patch: builtins.baseNameOf (toString patch) != "libyabridge-drop-32-bit-support.patch"
        ) old.patches;
    });
}
