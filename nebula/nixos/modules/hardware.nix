# hardware.nix

{ pkgs, ... }:

{
  # Firmware non libero ma redistribuibile (Wi-Fi, Bluetooth, ecc.)
  # Abilita anche il microcode Intel, impostato in hardware-configuration.nix
  hardware.enableRedistributableFirmware = true;

  # Decodifica video hardware sulla GPU Intel UHD 620 (VA-API)
  hardware.graphics.extraPackages = with pkgs; [
    intel-media-driver
  ];

  # Evita il throttling termico eccessivo sulle CPU Intel
  services.thermald.enable = true;

  # TRIM periodico (settimanale) per l'SSD
  services.fstrim.enable = true;

  # Aggiornamenti firmware dei dispositivi supportati (LVFS)
  # Uso: `fwupdmgr refresh && fwupdmgr get-updates`
  services.fwupd.enable = true;
}
