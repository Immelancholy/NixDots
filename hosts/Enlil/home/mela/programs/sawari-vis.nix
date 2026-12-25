{ config, pkgs, ... }:
let
  inherit (config.lib.stylix) colors;
  mkHex = colors: builtins.mapAttrs (_: value: "#${value}") colors;
  colors-hex = mkHex colors;
in
{
  home.packages = [
    pkgs.relic-sawari
  ];
  programs.sawari-vis = {
    enable = true;
    settings = {
      general = {
        fps = 60;
        mode = "mirror";
        theme = "stylix";
      };
      audio = {
        backend = "pulse";
        source = "virtual_cable_in.monitor";
        channels = 2;
        format = "f32le";
      };
      dsp = {
        fft_size = 8192;
        sensitivity = 1;
        gravity = 0.55;
        smoothing = 0.35;
      };
      themes.stylix = {
        stops = with colors-hex; [
          "${base0E}"
          "${base0D}"
          "${base0C}"
          "${base0B}"
          "${base0A}"
          "${base09}"
          "${base08}"
        ];
        mode = "blend";
        vertical_mix = 0.5;
        amplitude_mix = 0.5;
      };
    };
  };
}
