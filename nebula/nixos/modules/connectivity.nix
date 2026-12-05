{ config, pkgs, ... }:

{
  networking.hostName = "darkstar";

  # Rete e Wi-Fi
  networking.networkmanager.enable = true;

  # Bluetooth
  hardware.bluetooth = {
    enable = true;
    powerOnBoot = true;
  };
}
