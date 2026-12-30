{ pkgs, ... }:

{
  programs.labwc.enable = true;

  # Login grafico (configura greetd da sé)
  services.displayManager.regreet = {
    enable = true;
    settings.GTK.application_prefer_dark_theme = true;
  };

  security.polkit.enable = true;
  security.pam.services.swaylock = { };

  # File manager, cestino e montaggio di chiavette USB
  programs.thunar = {
    enable = true;
    plugins = with pkgs; [
      thunar-volman          # chiavette e dischi esterni
      thunar-archive-plugin  # "Estrai qui" dal menu
    ];
  };
  programs.xfconf.enable = true;  # salva le impostazioni di Thunar
  services.tumbler.enable = true; # miniature
  services.gvfs.enable = true;
  services.udisks2.enable = true;

  # Font
  fonts.packages = with pkgs; [
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    nerd-fonts.symbols-only # icone di eww e fuzzel
  ];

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

  environment.systemPackages = with pkgs; [
    # Ambiente labwc
    labwc-tweaks
    foot
    eww                # barra/widget (supporta Wayland)
    mako               # notifiche
    fuzzel
    jq
    wob                # indicatore volume/luminosità
    libnotify          # fornisce notify-send
    swaybg             # sfondo
    swaylock
    swayidle           # blocco schermo
    grim
    slurp              # screenshot
    swappy             # annotazione degli screenshot
    wl-clipboard
    brightnessctl
    pavucontrol
    lxqt.lxqt-policykit
    adwaita-icon-theme # icone per barra e applicazioni GTK
    arc-theme
   
    # Applicazioni
    feh              # immagini
    vlc                # video e audio
    xarchiver        # archivi
  ];
}
