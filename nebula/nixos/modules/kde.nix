{ config, pkgs, ... }:

{
  # Server grafico e layout tastiera (usato anche come fallback/XWayland)
  services.xserver.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };

  # Supporto touchpad / input libinput
  services.libinput.enable = true;

  # KDE Plasma 6 e Plasma Login Manager
  services.desktopManager.plasma6.enable = true;
  services.displayManager.plasma-login-manager.enable = true;

  # Pacchetti KDE a livello di sistema
  environment.systemPackages = with pkgs.kdePackages; [
    ark
    dolphin
    dragon
    kate
    koko
    spectacle
    elisa
    bluedevil
    kolourpaint
    kdenlive
  ];

  programs.kde-pim.enable = false;

}
