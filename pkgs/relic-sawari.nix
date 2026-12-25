{
  writeShellApplication,
  pkgs,
  self,
  ...
}:
writeShellApplication {
  name = "relic-sawari";

  runtimeInputs = with pkgs; [
    kitty
    self.inputs.sawari-vis.packages.${pkgs.stdenv.hostPlatform.system}.default
  ];

  text = ''
    kitty @ set-spacing padding=0
    kitty @ set-font-size 4
    sawari "$@"
    kitty @ set-spacing padding=default
    kitty @ set-font-size 10
  '';
}
