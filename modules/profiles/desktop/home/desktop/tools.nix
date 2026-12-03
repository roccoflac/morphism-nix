{ pkgs, ... }:

# Desktop session tools: image viewer, clipboard history, polkit agent,
# screen/recording + display utilities.

{
    programs.swayimg = {
        enable = true;

        initLua = ''
            swayimg.mode = "viewer"
            swayimg.decoration = false
            swayimg.overlay = false
            swayimg.imagelist.adjacent = true

            swayimg.text.visible = true
            swayimg.text.font = "JetBrainsMono Nerd Font"
            swayimg.text.size = 18
            swayimg.text.background = 0x881a1a24
            swayimg.text.color = 0xffe3e1e9

            swayimg.viewer.default_scale = "optimal"
            swayimg.viewer.set_window_background(0xaa141218)
            swayimg.gallery.thumb_size = 180
            swayimg.gallery.aspect = "fill"
            swayimg.gallery.window_color = 0xff141218
            swayimg.gallery.border_color = 0xffa8c7fa

            -- Arrow key navigation
            swayimg.viewer.on_key("right", function()
              swayimg.viewer.open("next")
            end)
            swayimg.viewer.on_key("left", function()
              swayimg.viewer.open("prev")
            end)
        '';
    };

    services.cliphist = {
        enable = true;
        allowImages = true;
    };

    services.hyprpolkitagent.enable = true;

    # services.hyprsunset = {
    #   enable = true;
    #   # Optional: configure temperature or gamma settings
    #   settings = {
    #     # Add configuration options here
    #   };
    # };

    home.packages = with pkgs; [
        wl-clipboard
        hyprsunset
    ];
}
