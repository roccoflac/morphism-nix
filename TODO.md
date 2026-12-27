# To do

- when nuvio gets a nix service set it up on my homeserver
- Find a clean fix to helium using dejavu font emojis instead of Noto Color Emoji
- Find a cleaner way to build yabridge and yabridgectl and have updating it easy, preferably pure nix and not needing ~/Projects/yabridge-master-build
- Remove unnecessary caelestia posthook for copying config

# When I can remove workarounds
Once yabridge releases a new package I can return to regular nixpkgs and not need to compile from source.

- Replace manual `xdg.configFile."caelestia/config.json"` with the native Home Manager CLI config option once it generates `caelestia/config.json` instead of `caelestia/cli.json`.
- Remove `config.json` (and eventually `shell.json`) from `makeCaelestiaConfigWritable` once upstream supports mutable configs cleanly.
- Remove the direct `caelestia-cli` flake input and manual `caelestia-shell` override once the shell input/nixpkgs provides the new C++ CLI and its runtime deps; rely on upstream `withCli` / module defaults. If keeping the direct input to track upstream, drop only the override once the shell input's nested CLI is updated.
- Point custom template manifest `to` paths directly at final destinations (e.g. `~/.config/sonora/themes/caelestia.json`) and remove `template-move.sh` from `postHook`.
- Remove `config-cleanup.sh`'s sleep-and-delete workaround once Caelestia can choose Discord client targets.
- Simplify Hyprland screenshot binds to omit the `$(date ...)` path argument if Caelestia gains native timestamped auto-save/naming.
- Pending upstream fixes (no local workaround currently): shell wrapper runtime PATH lacks `dart-sass`/`dconf`; built-in GTK CSS template has invalid `@primary` reference and misplaced `@import`.
