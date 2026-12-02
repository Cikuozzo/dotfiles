{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    htop
    wget
    curl
    gcc
    gnupg
    pinentry-qt
    usbutils

    # Toolchain Rust
    rustc
    cargo
    clippy
    rustfmt
  ];
}
