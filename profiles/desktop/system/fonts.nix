{ pkgs, ... }:

{
    fonts = {
        fontDir.enable = true;
        enableDefaultPackages = true;

        packages = with pkgs; [
            figtree
            helvetica-neue-lt-std
            fira-sans
            roboto
            corefonts
            nerd-fonts.jetbrains-mono
            noto-fonts
            noto-fonts-color-emoji
            dejavu_fonts

            nerd-fonts.symbols-only
            material-symbols
            material-design-icons
            papirus-icon-theme
        ];

        fontconfig = {
            enable = true;
            defaultFonts = {
                emoji = [ "Noto Color Emoji" ];
            };
        };
    };

}
