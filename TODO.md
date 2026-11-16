# To do

- Make sonora keybinds declarative and make lastfm details imperative
- Make caelestia scripts and templates declarative
- Check if reaper patchelf has been fixed upstream yet so I can remove the overlay
- make energy.nix make sense
- fix sudo-rs prompt
- improve comments and documentation and remove outdated information while keeping it lean.


# When I can remove workarounds
Linux kernel is currently on LTS because 7.3.4 zen breaks boot, check again once 7.3.5 releases.
Not sure when I can remove the caelestia post hook workaround.
Once yabridge releases a new package I can return to regular nixpkgs and not need to compile from source.
Once seanime releases a package that cleanly builds on nix I can update it.
