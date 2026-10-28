# Audio production (DAW, plugins).
#
# NOTE: reaper.nix next to this file is a fully kitted-out but currently
# DISABLED module (blocked on a ReaPack package snapshot; see the header
# comment in that file). It is intentionally NOT imported here.

{
    imports = [
        # ./reaper
        ./plugins.nix
    ];
}
