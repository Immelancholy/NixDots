{ config, ... }:
{
  boot = {
    extraModulePackages = with config.boot.kernelPackages; [
      (callPackage ../../../pkgs/xpad.nix { })
    ];
    kernelModules = [ "xpad" ];
  };
}
