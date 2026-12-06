{ config, pkgs, ... }:

{
  users.users."rocco" = {
    isNormalUser = true;
    description = "Rocco Rotondo";
    extraGroups = [
      "wheel"          # Permessi sudo
      "networkmanager" # Gestione rete (Wi-Fi / Ethernet)
      "video"          # Accelerazione hardware GPU, webcam, luminosità
    ];
    packages = with pkgs; [
    ];
  };
}
