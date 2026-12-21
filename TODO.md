# To do

- Make caelestia scripts and templates declarative
- when nuvio gets a nix service set it up on my homeserver
- Find a clean fix to helium using dejavu font emojis instead of Noto Color Emoji
- investigate weird things, like: 
    fish being in system/users instead of apps or something

# When I can remove workarounds
Not sure when I can remove the caelestia workaround.
Once yabridge releases a new package I can return to regular nixpkgs and not need to compile from source.
Once seanime releases a package that cleanly builds on nix I can update it.
Revert commit fe3f79f & 151198a when nixos packages new multi-scrobbler version

- Replace manual `xdg.configFile."caelestia/config.json"` with the native Home Manager CLI config option once it generates `caelestia/config.json` instead of `caelestia/cli.json`.
- Remove `config.json` (and eventually `shell.json`) from `makeCaelestiaConfigWritable` once upstream supports mutable configs cleanly.
- Remove the direct `caelestia-cli` flake input and manual `caelestia-shell` override once the shell input/nixpkgs provides the new C++ CLI and its runtime deps; rely on upstream `withCli` / module defaults. If keeping the direct input to track upstream, drop only the override once the shell input's nested CLI is updated.
- Point custom template manifest `to` paths directly at final destinations (e.g. `~/.config/sonora/themes/caelestia.json`) and remove `template-move.sh` from `postHook`.
- Remove `config-cleanup.sh`'s sleep-and-delete workaround once Caelestia can choose Discord client targets.
- Simplify Hyprland screenshot binds to omit the `$(date ...)` path argument if Caelestia gains native timestamped auto-save/naming.
- Pending upstream fixes (no local workaround currently): shell wrapper runtime PATH lacks `dart-sass`/`dconf`; built-in GTK CSS template has invalid `@primary` reference and misplaced `@import`.
