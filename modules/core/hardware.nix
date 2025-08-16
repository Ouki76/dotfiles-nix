{ config, ... }:
{
  hardware = {
    graphics = {
      enable = true;
      enable32Bit = true;
    };
    nvidia = {
      modesetting.enable = true;
      powerManagement.enable = true;

      open = false;
      package = config.boot.kernelPackages.nvidiaPackages.latest;
    };
  };
}
