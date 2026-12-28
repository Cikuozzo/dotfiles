{ pkgs, ... }:
{
  programs.labwc.enable = true;

  # Login grafico (config greetd da sé)
  services.displayManager.regreet.enable = true;
  
  security.polkit.enable = true;
  security.pam.services.swaylock = { };

  # Cestino e montaggio di chiavette USB in pcmanfm
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Font ed emoji che prima arrivavano con KDE
  fonts.packages = with pkgs; [ noto-fonts noto-fonts-color-emoji ];

  # App che chiedono al sistema se usare il tema scuro (GTK4, Firefox, ecc.)
  programs.dconf = {
    enable = true;
    profiles.user.databases = [{
      settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";
    }];
  };
  xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];

  # App Qt
  qt = {
    enable = true;
    platformTheme = "gnome";
    style = "adwaita-dark";
  };

  # Schermata di login
  services.displayManager.regreet.settings.GTK.application_prefer_dark_theme = true;

  # === eww: daemon avviato con la sessione grafica ===
  systemd.user.services.eww = {
    enable = true;
    description = "Eww daemon";
    after = [ "graphical-session.target" ];
    wantedBy = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = "${pkgs.eww}/bin/eww daemon --no-daemonize";
      Restart = "on-failure";
    };
  };

  environment.systemPackages = with pkgs; [
    foot
    eww               # barra/widget (supporta Wayland)
    ghostty           # terminale
    pcmanfm           # file manager
    mako              # notifiche
    bluez
    jq
    upower
    swaybg            # sfondo
    swaylock swayidle # blocco schermo
    grim
    slurp        # screenshot
    swappy            # annotazione degli screenshot
    wl-clipboard
    brightnessctl
    pavucontrol
    lxqt.lxqt-policykit
    adwaita-icon-theme # icone per barra e applicazioni GTK
  ];
}
