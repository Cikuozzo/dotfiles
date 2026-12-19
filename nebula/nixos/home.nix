{ config, pkgs, ... }:

{
  home.username = "rocco";
  home.homeDirectory = "/home/rocco";
  home.stateVersion = "26.11";

  home.packages = with pkgs; [
    firefox
    kicad
    freecad
    openscad
    emacs-pgtk
    vesktop
    localsend
    obsidian
    octaveFull
    qbittorrent
    ladybird
    prismlauncher
    wireshark
    nmap
    bitwarden-desktop
    telegram-desktop
    neovim
 ];

  programs.home-manager.enable = true;
}
