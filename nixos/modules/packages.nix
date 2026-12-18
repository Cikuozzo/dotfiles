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
    alsa-utils
    gnumake

    # Toolchain Rust
    rustc
    cargo
    clippy
    rustfmt

    # Strumenti di verifica GPU: `clinfo` (OpenCL), `vainfo` (VA-API)
    clinfo
    libva-utils

    # Wi-Fi USB (D-Link DWA-171 Rev C)
    usb-modeswitch
    iw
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

}
