# gaming.nix

{ pkgs, ... }:

{
  # Steam (con librerie a 32 bit, regole udev per i controller, ecc.)
  programs.steam.enable = true;

  # GameMode: ottimizzazioni di CPU/scheduler mentre un gioco è in esecuzione
  programs.gamemode.enable = true;

  # Deadlock richiede un vm.max_map_count alto (almeno 262144)
  boot.kernel.sysctl."vm.max_map_count" = 1048576;

  # umu-launcher: avvia giochi con Proton fuori da Steam
  environment.systemPackages = [ pkgs.umu-launcher ];
}
