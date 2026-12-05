{
  lib,
  pkgs,
  inputs,
  config,
  ...
}:
{
  boot.secureBoot.enable = true;
  boot.kernelPackages = lib.mkForce pkgs.cachyosKernels.linuxPackages-cachyos-bore-lto-x86_64-v3;
  boot.blacklistedKernelModules = [
    "cpufreq_powersave"
  ];
  boot.kernelModules = [
    "cpufreq_performance"
  ];
  boot.kernelParams = [
    "amd_pstate=active"
  ];
  powerManagement.cpuFreqGovernor = lib.mkForce "performance";

  systemd.services.cpuprofile =
    let
      cpuprofile = pkgs.cpuprofile.override { cpupower = config.boot.kernelPackages.cpupower; };
    in
    {
      description = "AMD Profile Setup";
      after = [ "graphical-session.target" ];
      wantedBy = [ "multi-user.target" ];
      path = [
        pkgs.kmod
      ];
      serviceConfig = {
        ExecStart = "${lib.getExe cpuprofile}";
        RemainAfterExit = "yes";
        SuccessExitStatus = "0 237";
      };
    };

  boot.kernel.sysctl = {
    "vm.max_map_count" = 2147483642;
  };
  # specialisation."Music" = {
  #   inheritParentConfig = true;
  #   configuration = {
  #     boot.kernelPatches = [
  #       {
  #         name = "rt-patches";
  #         patch = "${inputs.cachyosPatchesSrc}/7.3/misc/0001-rt-i915.patch";
  #         structuredExtraConfig = with lib.kernel; {
  #           PREEMPT_RT = yes;
  #         };
  #       }
  #     ];
  #     musnix = {
  #       enable = true;
  #       rtcqs.enable = true;
  #     };
  #   };
  # };
}
