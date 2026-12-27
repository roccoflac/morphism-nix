# Load i2c-dev and grant access to /dev/i2c-* so DDC/CI tools
# (ddcutil, used by Caelestia for external monitor brightness) work.

{
    hardware.i2c.enable = true;
}
