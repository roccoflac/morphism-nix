# Power and storage services. (gvfs rides along here with the rest of the
# storage/upower stack, as it did in the old system.nix.)

{
    powerManagement.enable = true;
    services.fstrim.enable = true;
    services.upower.enable = true;
    services.gvfs.enable = true;
    services.power-profiles-daemon.enable = true;
}
