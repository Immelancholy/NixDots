{ self }:
pkgs: {
  autoeq-fiio = pkgs.callPackage ./autoeq-fiio.nix { };
  keychron-udev-rules = pkgs.callPackage ./keychron-udev-rules.nix { };
  momoisay = pkgs.callPackage ./momoisay.nix { inherit self; };
  pipemixer = pkgs.callPackage ./pipemixer.nix { inherit self; };
  toggle-tsui = pkgs.callPackage ./toggle-tsui.nix { inherit self; };
  bibata-hyprcursor = pkgs.callPackage ./bibata-hyprcursor { };
  toofan = pkgs.callPackage ./toofan.nix { inherit self; };
  rebelle = pkgs.callPackage ./rebelle.nix { inherit self; };
  cpuprofile = pkgs.callPackage ./cpuprofile.nix { };
  tahoma2d = pkgs.callPackage ./tahoma2d.nix { };
  relic-sawari = pkgs.callPackage ./relic-sawari.nix { inherit self; };
}
