{ config, pkgs, lib, ... }:

{
  # Disabilita il deep link power saving sul driver rtw88 (RTL8811CU / D-Link DWA-171 Rev C)
  boot.extraModprobeConfig = ''
    options rtw88_core disable_lps_deep=y
  '';

  # Pacchetti e regole udev per usb_modeswitch
  services.udev.packages = with pkgs; [
    usb-modeswitch
    usb-modeswitch-data
  ];

  # Commuta automaticamente l'adattatore da modalità CD-ROM (0bda:1a2b) a Wi-Fi (2001:331d)
  services.udev.extraRules = ''
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="0bda", ATTR{idProduct}=="1a2b", RUN+="${pkgs.usb-modeswitch}/bin/usb_modeswitch -K -v 0bda -p 1a2b"
  '';

  environment.systemPackages = with pkgs; [
    usb-modeswitch
    iw
    usbutils
  ];

  # Configura NetworkManager disattivando powersave e randomizzazione MAC in scansione
  networking.networkmanager = {
    enable = lib.mkDefault true;
    wifi.powersave = false;
    wifi.scanRandMacAddress = false;
  };
}
