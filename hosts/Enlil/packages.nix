{
  pkgs,
  inputs,
  ...
}:
{
  environment.systemPackages = with pkgs; [
    rebelle
    anifetch
    autoeq-fiio
    picard
    winboat
    freerdp
    sshpass
    nix-prefetch
    heroic
    # blender
    gparted-full
    inputs.agenix.packages.${pkgs.stdenv.hostPlatform.system}.default
    tahoma2d
  ];
}
