{ lib, pkgs, ... }: {
  boot.secureBoot.enable = true;
  boot.kernelPackages = lib.mkForce pkgs.cachyosKernels.linuxPackages-cachyos-rt-bore-lto;
  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
  };
}
