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
    obsidian
    octaveFull
    qbittorrent
    ladybird
    prismlauncher
    nmap
    bitwarden-desktop
    telegram-desktop
    neovim
    proton-vpn
  ];

  programs.home-manager.enable = true;
}
