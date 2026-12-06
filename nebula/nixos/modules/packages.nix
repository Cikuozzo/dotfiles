{ config, pkgs, ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  fonts.packages = with pkgs; [
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
];

  environment.systemPackages = with pkgs; [
    git
    htop
    wget
    curl
    gcc
    gnupg
    pinentry-qt
    fastfetch
    papirus-icon-theme
    kile
    texliveFull
    efibootmgr
    usbutils
    pciutils

    # Toolchain Rust
    rustc
    cargo
    clippy
    rustfmt

    # Verifica della decodifica video hardware: `vainfo` (VA-API)
    libva-utils
  ];

  # GnuPG agent con pinentry grafico per KDE
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-qt;
  };

  # AppImage
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

  # Steam (con librerie a 32 bit, regole udev per i controller, ecc.)
  programs.steam.enable = true;

  # LocalSend con la porta del firewall aperta (altrimenti non riceve file)
  programs.localsend = {
    enable = true;
    openFirewall = true;
  };
}
