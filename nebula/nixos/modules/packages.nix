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

    # Toolchain Rust
    rustc
    cargo
    clippy
    rustfmt
  ];
}
