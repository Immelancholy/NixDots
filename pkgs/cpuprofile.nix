{
  writeShellScriptBin,
  pkgs,
  cpupower ? pkgs.linuxKernel.packages.linux_latest.cpupower,
}:
writeShellScriptBin "cpuprofile" ''
  sleep 40
  echo "performance" | tee /sys/devices/system/cpu/cpu0/cpufreq/energy_performance_preference
  ${cpupower}/bin/cpupower frequency-set -g performance
''
