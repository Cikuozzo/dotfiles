{ config, pkgs, ... }:

{
  home.username = "rocco";
  home.homeDirectory = "/home/rocco";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    firefox
    kicad
    freecad
    openscad
    emacs
    obsidian
    obs-studio
    octave
    
  ];

  programs.home-manager.enable = true;
}
