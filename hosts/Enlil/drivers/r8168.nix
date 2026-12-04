{ config, ... }:
{
  boot = {
    extraModulePackages = [
      (config.boot.kernelPackages.callPackage ../../../pkgs/r8168.nix { })
    ];
    kernelModules = [ "r8168" ];
    blacklistedKernelModules = [
      "r8169"
    ];
  };
}
