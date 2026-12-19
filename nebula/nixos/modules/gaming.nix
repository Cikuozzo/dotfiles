# gaming.nix

{ pkgs, ... }:

{
  # Steam (con librerie a 32 bit, regole udev per i controller, ecc.)
  programs.steam.enable = true;

  # GameMode: ottimizzazioni di CPU/scheduler mentre un gioco è in esecuzione
  programs.gamemode.enable = true;

  # umu-launcher: avvia giochi con Proton fuori da Steam
  environment.systemPackages = [ pkgs.umu-launcher ];
}
