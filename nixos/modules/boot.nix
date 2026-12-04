{ ... }:

{
  boot.loader = {
    # Il sistema è UEFI, quindi GRUB va installato in modalità EFI
    efi.canTouchEfiVariables = true;

    grub = {
      enable = true;
      efiSupport = true;
      device = "nodev"; # nessun disco specifico: in UEFI GRUB va nella ESP

      # Rileva gli altri sistemi operativi installati (es. Windows)
      useOSProber = true;
    };
  };
}
