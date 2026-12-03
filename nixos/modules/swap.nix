# swap.nix
{ ... }:

{
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 50; # ~8 GB di dispositivo zram, con zstd occupa molta meno RAM reale
    priority = 100;
  };

  # Tuning consigliato per zram (swap in RAM, quindi veloce)
  boot.kernel.sysctl = {
    "vm.swappiness" = 180;
    "vm.page-cluster" = 0;
    "vm.watermark_boost_factor" = 0;
    "vm.watermark_scale_factor" = 125;
  };
}
