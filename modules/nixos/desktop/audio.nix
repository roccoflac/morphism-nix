{ pkgs, ... }:

# Audio stack. Note: the PulseAudio @audio PAM rtprio/memlock limits moved
# here alongside PipeWire (they used to sit in system.nix).

{
    security.rtkit.enable = true;
    services.pulseaudio.enable = false;
    services.pipewire = {
        enable = true;
        alsa.enable = true;
        alsa.support32Bit = true;
        wireplumber.enable = true;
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

        # force 2 periods instead of 3
        wireplumber.extraConfig."99-alsa-lowlatency" = {
            "monitor.alsa.rules" = [
                {
                    # Target both the output stream and the input stream directly
                    matches = [
                        { "node.name" = "~alsa_output.*"; }
                        { "node.name" = "~alsa_input.*"; }
                    ];
                    actions = {
                        update-props = {
                            "api.alsa.period-num" = 2;
                            "api.alsa.headroom" = 0; # Erases safety buffer padding
                            "api.alsa.disable-batch" = true; # Force strict, immediate IRQ timing
                        };
                    };
                }
            ];
        };
    };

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
