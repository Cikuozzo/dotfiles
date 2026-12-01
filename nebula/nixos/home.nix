{ config, pkgs, ... }:

{
  home.username = "rocco";
  home.homeDirectory = "/home/rocco";
  home.stateVersion = "26.05";

  home.packages = with pkgs; [
    firefox
  ];

  programs.home-manager.enable = true;
}
