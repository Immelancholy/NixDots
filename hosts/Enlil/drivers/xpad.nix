{ config, ... }:
{
  boot = {
    extraModulePackages = [
      (config.boot.kernelPackages.callPackage ../../../pkgs/xpad.nix { })
    ];
    kernelModules = [ "xpad" ];
  };
}
