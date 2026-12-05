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
    steam
    discord
    xivlauncher
    localsend
    obsidian
    octaveFull
    qbittorrent
    ladybird
  ];

  programs.home-manager.enable = true;
}
