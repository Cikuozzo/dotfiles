{ config, pkgs, ... }:

{
  # Allow unfree packages
  nixpkgs.config.allowUnfree = true;

  fonts.packages = with pkgs; [
    noto-fonts-cjk-sans
    noto-fonts-cjk-serif
    noto-fonts
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
  ];

  environment.systemPackages = with pkgs; [
    tree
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
    unzip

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

  # GnuPG agent con pinentry grafico
  programs.gnupg.agent = {
    enable = true;
    pinentryPackage = pkgs.pinentry-qt;
  };

  # Wireshark: crea il gruppo "wireshark" e permette di catturare senza root
  programs.wireshark = {
    enable = true;
    package = pkgs.wireshark;
  };

  # LocalSend: installa l'app e apre la porta 53317 nel firewall
  programs.localsend.enable = true;

  # AppImage
  programs.appimage = {
    enable = true;
    binfmt = true;
  };

}
