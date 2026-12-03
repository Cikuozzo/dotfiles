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
    emacs
  ];

  programs.home-manager.enable = true;
}
