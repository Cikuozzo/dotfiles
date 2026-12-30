# hardware.nix

{ ... }:

{
  # Firmware non libero ma redistribuibile (Wi-Fi, Bluetooth, GPU, ecc.)
  # Abilita anche il microcode della CPU, impostato in hardware-configuration.nix
  hardware.enableRedistributableFirmware = true;

  # TRIM periodico (settimanale) per l'SSD
  services.fstrim.enable = true;

  # Aggiornamenti firmware dei dispositivi supportati (LVFS)
  # Uso: `fwupdmgr refresh && fwupdmgr get-updates`
  services.fwupd.enable = true;

  services.power-profiles-daemon.enable = true;
}
