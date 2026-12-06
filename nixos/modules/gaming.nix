# gaming.nix

{ ... }:

{
  # Steam (con librerie a 32 bit, regole udev per i controller, ecc.)
  programs.steam.enable = true;

  # GameMode: ottimizzazioni di CPU/scheduler mentre un gioco è in esecuzione
  programs.gamemode.enable = true;
}
