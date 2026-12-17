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
    gimp
    krita
    obs-studio
    vesktop
    xivlauncher
    localsend
    obsidian
    octaveFull
    qbittorrent
    ladybird
    prismlauncher
    deadlock-mod-manager
    wireshark
    nmap
    bitwarden-desktop
    telegram-desktop
    neovim
 ];

  programs.home-manager.enable = true;
}
