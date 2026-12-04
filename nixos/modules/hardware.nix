# hardware.nix

{ ... }:

{
  # Microcode AMD (Ryzen 5 5600): correzioni di sicurezza e stabilità della CPU
  hardware.cpu.amd.updateMicrocode = true;

  # Firmware non libero ma redistribuibile (Wi-Fi, Bluetooth, GPU, ecc.)
  hardware.enableRedistributableFirmware = true;

  # TRIM periodico (settimanale) per l'SSD
  services.fstrim.enable = true;

  # Aggiornamenti firmware dei dispositivi supportati (LVFS)
  # Uso: `fwupdmgr refresh && fwupdmgr get-updates`
  services.fwupd.enable = true;
}
