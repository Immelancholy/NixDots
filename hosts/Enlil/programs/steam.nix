{
  pkgs,
  lib,
  ...
}:
let
  steam_pkg = pkgs.steam.override {
    extraEnv = {
      OBS_VKCAPTURE = true;
      MANGOHUD = true;
      LD_PRELOAD = "${pkgs.gamemode.lib}/lib/libgamemode.so";

    };
  };
in
{
  programs.steam = {
    enable = true;
    package = lib.mkForce steam_pkg;
    gamescopeSession = {
      enable = true;
    };
  };
}
