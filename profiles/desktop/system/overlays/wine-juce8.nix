{ inputs, ... }:

let
  wineJucePatches = inputs.wine-juce8-patches // {
    name = "wine-juce8-plugin-fixes";
  };
in
final: prev:

{
    # Local-only Wine build; deliberately does not override wine/wine-staging
    # so the existing Bottles runners and global Wine stay untouched.
    "wine-juce8-11.20" = final.callPackage ../../../../packages/wine-juce8-11.20.nix {
        pkgs = final;
        inherit wineJucePatches;
    };
}
