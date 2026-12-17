{ pkgs, ... }:

{
  # Database dei canali Wi-Fi (necessario per il dominio regolatorio)
  hardware.wirelessRegulatoryDatabase = true;

  # rtw88 (RTL8811CU / D-Link DWA-171 Rev C):
  # - disabilita il deep link power saving
  # - imposta il dominio regolatorio italiano per cfg80211
  boot.extraModprobeConfig = ''
    options rtw88_core disable_lps_deep=y
    options cfg80211 ieee80211_regdom=IT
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

  # Configura NetworkManager disattivando powersave e randomizzazione MAC in scansione
  networking.networkmanager = {
    wifi.powersave = false;
    wifi.scanRandMacAddress = false;
  };
}
