# swap.nix
{ ... }:

{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100; # ~8 GB di dispositivo zram, con zstd occupa molta meno RAM reale
    priority = 100;
  };

  # Tuning consigliato per zram (swap in RAM, quindi veloce)
  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.page-cluster" = 0;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
  };

  # Se RAM e swap stanno per finire termina il processo più pesante (di solito
  # il gioco) invece di lasciare il PC bloccato in thrashing.
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;   # % di RAM libera sotto cui interviene
    freeSwapThreshold = 10; # % di swap libero sotto cui interviene
  };
}
