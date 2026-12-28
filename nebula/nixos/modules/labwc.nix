{ pkgs, ... }:
{
  programs.labwc.enable = true;

  # Login grafico (configura greetd da sé)
  services.displayManager.regreet.enable = true;
  
  security.polkit.enable = true;
  security.pam.services.swaylock = { };

  # Cestino e montaggio di chiavette USB in pcmanfm
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Font ed emoji che prima arrivavano con KDE
  fonts.packages = with pkgs; [ noto-fonts noto-fonts-color-emoji ];

  # Tema scuro: app GTK e barra sfwbar
  environment.sessionVariables.GTK_THEME = "Adwaita:dark";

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

  # Barre del titolo e menu di labwc
  environment.etc."xdg/labwc/themerc-override".text = ''
    window.active.title.bg.color: #303030
    window.inactive.title.bg.color: #242424
    window.active.label.text.color: #ffffff
    window.inactive.label.text.color: #999999
    window.active.button.unpressed.image.color: #ffffff
    window.inactive.button.unpressed.image.color: #999999
    menu.items.bg.color: #242424
    menu.items.text.color: #ffffff
    menu.items.active.bg.color: #3584e4
    menu.items.active.text.color: #ffffff
    osd.bg.color: #242424
    osd.label.text.color: #ffffff
  '';

  environment.systemPackages = with pkgs; [
    sfwbar            # barra con menu, taskbar e tray
    python3           # per alcuni widget di sfwbar
    ghostty              # terminale
    pcmanfm           # file manager
    mako              # notifiche
    swaybg            # sfondo
    swaylock swayidle # blocco schermo
    grim 
    slurp             # screenshot
    swappy            # annotazione degli screenshot
    wl-clipboard
    brightnessctl
    pavucontrol
    lxqt.lxqt-policykit
    adwaita-icon-theme # icone per barra e applicazioni GTK
  ];
}
