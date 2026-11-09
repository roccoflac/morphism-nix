# TEMPORARY WORKAROUND — pin the patchelf used to autoPatchelf REAPER to the
# last known-good version (0.15.5).
#
# Problem: patchelf 0.19.x (nixpkgs goes 0.15.5 -> 0.19.0 directly) corrupts
# REAPER's pre-compiled binary during autoPatchelfHook's rpath rewriting;
# the 7.82 binary segfaults instantly on launch (reproduced: even
# `reaper --version` dumps core).
#
# patchelf is NOT a listed build input of reaper's — it comes from
# stdenv's initial PATH (see `nix-store -qR <stdenv>`), so a global pin
# would trigger a stdenv rebuild cascade. Instead:
#   * prepend patchelf 0.15.5 to reaper's own nativeBuildInputs so
#     auto-patchelf's bare `patchelf` PATH lookup resolves to it, and
#   * set dontPatchELF so stdenv's own patchELF fixup hook
#     (`patchelf --shrink-rpath`, cosmetic RPATH shrinking) also skips the
#     binary entirely.
#
# Scope: reaper only. reaper-sws-extension / reaper-reapack-extension build
# from source and don't touch patchelf.
#
# How to undo once fixed upstream (watch NixOS/patchelf and nixpkgs):
#   1. remove the `nixpkgs.overlays` line in
#      modules/profiles/desktop/default.nix
#   2. delete this directory
#   (or just `git revert` the commit that added it)

final: prev:
let
    patchelf-0-15 = prev.patchelf.overrideAttrs (old: {
        pname = "patchelf";
        version = "0.15.5";
        src = prev.fetchurl {
            url = "https://github.com/NixOS/patchelf/releases/download/0.15.5/patchelf-0.15.5.tar.bz2";
            hash = "sha256-E02LFkLBmE6FYjvAm/pYKayzIs9sgNzGDVcdzcrQng0=";
        };
    });
in
{
    reaper = prev.reaper.overrideAttrs (old: {
        nativeBuildInputs = [ patchelf-0-15 ] ++ (old.nativeBuildInputs or [ ]);
        dontPatchELF = true;
    });
}
