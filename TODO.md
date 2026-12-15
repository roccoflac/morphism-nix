# To do

- Make caelestia scripts and templates declarative
- Remove /modules and make profiles/ be at root level
- remove stremio entirely, cleanly
- when nuvio gets a nix service set it up on my homeserver
- investigate weird things, like: 
    fish being in system/users instead of apps or something
    nixcord flake imported as a nixos module instead of home manager module in desktop default.nix


# When I can remove workarounds
Not sure when I can remove the caelestia workaround.
Once yabridge releases a new package I can return to regular nixpkgs and not need to compile from source.
Once seanime releases a package that cleanly builds on nix I can update it.
Revert commit fe3f79f & 151198a when nixos packages new multi-scrobbler version
