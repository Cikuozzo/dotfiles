{ config, pkgs, ... }:

{
  users.users."rocco" = {
    isNormalUser = true;
    description = "Rocco Rotondo";
    extraGroups = [
      "wheel"          # Permessi sudo
      "networkmanager" # Gestione rete (Wi-Fi / Ethernet)
      "audio"          # Accesso diretto ai dispositivi audio
      "video"          # Accelerazione hardware GPU, webcam, luminosità
      "input"          # Dispositivi di input (utile per Wayland/controller)
      "storage"        # Montaggio dispositivi rimovibili (USB)
      "lp"             # Gestione stampanti
      "scanner"        # Gestione scanner
    ];
    packages = with pkgs; [
    ];
  };
}
