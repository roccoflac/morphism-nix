{ pkgs, config, ... }:

{
  programs.hyprland = {
    enable = true;
    withUWSM = true;
    xwayland.enable = true;
  };

  services.gnome.gnome-keyring.enable = true;
  services.dbus.enable = true;
  security.pam.services.login.enableGnomeKeyring = true;

  environment.sessionVariables.NIXOS_OZONE_WL = "1";

  # Load i2c-dev and grant access to /dev/i2c-* so DDC/CI tools
  # (ddcutil, used by Caelestia for external monitor brightness) work.
  hardware.i2c.enable = true;

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  xdg.terminal-exec = {
    enable = true;
    settings.default = [ "foot.desktop" ];
  };

  xdg.portal = {
    enable = true;
    config.common.default = [ "gtk" ];

    extraPortals = with pkgs; [
      xdg-desktop-portal-hyprland
      xdg-desktop-portal-gtk
    ];
  };

  security.rtkit.enable = true;
  services.pulseaudio.enable = false;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;

    extraConfig.pipewire."99-pipewire-settings" = {
      "context.properties" = {
        "default.clock.rate" = 48000;
        "default.clock.quantum" = 1024;
        "default.clock.min-quantum" = 64;
        "default.clock.max-quantum" = 2048;
      };
    };
  };
}
