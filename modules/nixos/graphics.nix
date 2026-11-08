{ pkgs, ... }:

{
    hardware.graphics = {
        enable = true;
        enable32Bit = true;
        extraPackages = with pkgs; [
            intel-media-driver
            vpl-gpu-rt
            vulkan-loader
            vulkan-validation-layers
            vulkan-extension-layer
        ];
        extraPackages32 = with pkgs.pkgsi686Linux; [
            vulkan-loader
        ];
    };

    environment.sessionVariables = {
        LIBVA_DRIVER_NAME = "iHD";
    };
}
