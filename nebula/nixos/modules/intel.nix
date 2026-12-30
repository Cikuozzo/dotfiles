# intel.nix
# Accelerazione grafica Intel (UHD 620, Gen8)

{ pkgs, ... }:

{
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver            # VA-API (video)
      intel-compute-runtime-legacy1 # OpenCL per Gen9-11
    ];
  };

  environment.sessionVariables.LIBVA_DRIVER_NAME = "iHD";
}
