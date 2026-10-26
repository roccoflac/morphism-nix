{ pkgs, ... }:

{
  fonts = {
    fontDir.enable = true;

    packages = with pkgs; [
      lexend
      figtree
      nerd-fonts.jetbrains-mono
      nerd-fonts.symbols-only
      material-symbols
      material-design-icons
      papirus-icon-theme
    ];
  };
}
