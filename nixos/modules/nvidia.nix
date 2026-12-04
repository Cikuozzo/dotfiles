# nvidia.nix

{ config, pkgs, ... }:

{
  # Serve anche per Wayland, nonostante il nome
  services.xserver.videoDrivers = [ "nvidia" ];

  hardware.graphics = {
    enable = true;
    enable32Bit = true; # Steam, Wine, ecc.

    # Decodifica video hardware (VA-API -> NVDEC)
    extraPackages = with pkgs; [
      nvidia-vaapi-driver
    ];
  };

  hardware.nvidia = {
    # La 4060 (Ada) usa i moduli kernel open
    open = true;

    modesetting.enable = true; # necessario per Wayland
    powerManagement.enable = false;
    nvidiaSettings = true;

    package = config.boot.kernelPackages.nvidiaPackages.stable;
  };

  environment.sessionVariables = {
    LIBVA_DRIVER_NAME = "nvidia";
    NVD_BACKEND = "direct";
    MOZ_DISABLE_RDD_SANDBOX = "1"; # Firefox con VA-API
  };

  # Strumenti di verifica: `clinfo` (OpenCL), `vainfo` (VA-API)
  environment.systemPackages = with pkgs; [
    clinfo
    libva-utils
  ];
}
