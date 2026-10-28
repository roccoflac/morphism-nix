{ pkgs, ... }:

{
    fonts = {
        fontDir.enable = true;
        enableDefaultPackages = true;

        packages = with pkgs; [
            figtree
            helvetica-neue-lt-std
            lexend
            fira-sans
            roboto
            corefonts
            nerd-fonts.jetbrains-mono

            nerd-fonts.symbols-only
            material-symbols
            material-design-icons
            papirus-icon-theme
        ];
    };
}
