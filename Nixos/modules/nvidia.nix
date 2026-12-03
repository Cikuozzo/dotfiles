# nvidia.nix

{config, lib, pkgs, ...}:

{

    nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) [
        "nvidia-x11"
        "nvidia-settings"
        "nvidia-persistenced"
        ];


    services.xserver.videoDrivers = [ "nvidia" ];

    hardware.graphics = {
        enable = true;
        enable32Bit = true;
    };

    hardware.nvidia = {
        open = true;

        modesetting.enable = true;
        powerManagement.enable = false;
        nvidiaSettings = true;

        package = config.boot.kernelPackages.nvidiaPackages.stable;
    };
}
