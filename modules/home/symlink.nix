{ config, pkgs, ... }:

{
  home.file.".local/share/fonts".source =
    config.lib.file.mkOutOfStoreSymlink "/run/current-system/sw/share/fonts";
}
