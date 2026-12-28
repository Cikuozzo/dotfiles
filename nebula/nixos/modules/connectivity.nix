{ config, pkgs, ... }:

{
  networking.hostName = "nebula";

  # Rete e Wi-Fi
  networking.networkmanager = {
    enable = true;
    wifi.backend = "wpa_supplicant";
  };
  
  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
