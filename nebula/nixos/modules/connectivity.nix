{ config, pkgs, ... }:

{
  networking.hostName = "darkstar";

  # Rete e Wi-Fi (iwd come backend di NetworkManager)
  networking.networkmanager = {
    enable = true;
    wifi.backend = "iwd";
  };
  networking.wireless.iwd.enable = true;

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
