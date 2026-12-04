{ config, pkgs, ... }:

{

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
    power-profiles-daemon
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
  ];
}
