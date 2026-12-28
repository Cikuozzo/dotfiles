{ pkgs, ... }:
{
  programs.labwc.enable = true;

  # Login grafico (configura greetd da sé)
  services.displayManager.regreet.enable = true;
  
  security.polkit.enable = true;
  security.pam.services.swaylock = { };
  services.blueman.enable = true;

  environment.systemPackages = with pkgs; [
    sfwbar            # barra con menu, taskbar e tray
    python3           # per alcuni widget di sfwbar
    foot              # terminale
    pcmanfm           # file manager
    mako              # notifiche
    swaybg            # sfondo
    swaylock swayidle # blocco schermo
    grim slurp        # screenshot
    wl-clipboard
    brightnessctl
    pavucontrol
    networkmanagerapplet
    blueman
    lxqt.lxqt-policykit
  ];
}
