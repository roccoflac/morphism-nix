{ pkgs, ... }:

# Audio stack: PipeWire and the @audio real-time limits.

{
    security.rtkit.enable = true;
    services.pulseaudio.enable = false;

    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        wireplumber.enable = true;
        pulse.enable = true;

        extraConfig.pipewire."99-pipewire-settings" = {
            "context.properties" = {
                "default.clock.rate" = 48000;
                "default.clock.quantum" = 1024;
                "default.clock.min-quantum" = 64;
                "default.clock.max-quantum" = 2048;
            };
        };
    };

    # allows reaper to read cpu latency.
    services.udev.extraRules = ''
        KERNEL=="cpu_dma_latency", OWNER="root", GROUP="audio", MODE="0660"
    '';

    environment.systemPackages = with pkgs; [
        pipewire.jack
    ];

    security.pam.loginLimits = [
        {
            domain = "@audio";
            item = "rtprio";
            type = "-";
            value = "95";
        }
        {
            domain = "@audio";
            item = "memlock";
            type = "-";
            value = "unlimited";
        }
        {
            domain = "@audio";
            item = "nice";
            type = "-";
            value = "-11";
        }
    ];
}
