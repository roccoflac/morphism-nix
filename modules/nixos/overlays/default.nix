# Overlay wiring. An entry in the list is a `final: prev:` overlay function.
# See the individual files for what they do and how to remove them.

final: prev:
prev.lib.composeManyExtensions
  [
    # TEMPORARY: pin patchelf 0.15.5 for the reaper build (patchelf 0.19.x
    # corrupts its prebuilt binary, instant segfault). Remove when upstream
    # is fixed.
    (import ./reaper-patchelf.nix)
  ]
  final
  prev
