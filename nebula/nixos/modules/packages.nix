{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    htop
    wget
    curl
    gcc

    # Toolchain Rust
    rustc
    cargo
    clippy
    rustfmt
  ];
}
