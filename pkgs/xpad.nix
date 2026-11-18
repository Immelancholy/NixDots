{
  lib,
  stdenv,
  fetchFromGitHub,
  kernel,
}:
stdenv.mkDerivation rec {
  pname = "paroj-xpad";
  version = "0.4";

  src = fetchFromGitHub {
    owner = "Immelancholy";
    repo = "xpad";
    rev = "c89fcce54c802267f811ce1c0aaf3e42b1fd122b";
    hash = "sha256-oIw5Fmtoj3q8PFNlg6ABzT0Luk8lYKxnc4Tg3vnQICA=";
  };

  nativeBuildInputs = kernel.moduleBuildDependencies;

  makeFlags = kernel.makeFlags ++ [
    "-C"
    "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
    "CC=clang"
    ''M="$PWD"''
  ];

  buildFlags = [ "modules" ];
  installFlags = [ "INSTALL_MOD_PATH=${placeholder "out"}" ];
  installTargets = [ "modules_install" ];

  meta = with lib; {
    description = "xpad kernel module";
    homepage = "https://github.com/paroj/xpad";
    license = licenses.gpl2Plus;
    platforms = platforms.linux;
  };
}
