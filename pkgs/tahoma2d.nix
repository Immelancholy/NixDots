{
  stdenv,
  fetchFromGitHub,

  cmake,
  pkg-config,
  autoPatchelfHook,

  qt5,
  boost,
  opencv4WithoutCuda,
  superlu,
  lzo,
  freetype,
  libmypaint,
  libjpeg_turbo,
  libpng,
  lz4,
  json_c,
  glew,
  freeglut,
  libGL,
  libGLU,
  zlib,
  blas,
  ffmpeg,
  libgphoto2,
  libdeflate,
}:

let
  qt = qt5;
in
stdenv.mkDerivation (finalAttrs: {
  pname = "tahoma2d";
  version = "1.6.3";

  src = fetchFromGitHub {
    owner = "tahoma2d";
    repo = "tahoma2d";
    tag = "v${finalAttrs.version}";
    hash = "sha256-wQTAeiVEJEAuotxqM75IakOBSGPbfvp/KFH8Zp+EZYY=";
  };

  nativeBuildInputs = [
    cmake
    pkg-config
    autoPatchelfHook
    qt.wrapQtAppsHook
  ];

  buildInputs = [
    qt.qtbase
    qt.qtsvg
    qt.qtscript
    qt.qttools
    qt.qtmultimedia
    qt.qtserialport

    boost
    opencv4WithoutCuda
    superlu
    lzo
    freetype
    libmypaint
    libjpeg_turbo
    libpng
    lz4
    json_c
    glew
    freeglut
    libGL
    libGLU
    zlib
    blas
    ffmpeg
    libgphoto2
    libdeflate
  ];

  # Tahoma2D ships a modified version of libtiff.
  preConfigure = ''
    cd thirdparty/tiff-4.2.0 || exit

    ./configure \
            --with-pic \
            --disable-jbig \
            --disable-webp

    make -j"$NIX_BUILD_CORES"

    cd ../..
  '';

  configurePhase = ''
    runHook preConfigure

    cmake -S toonz/sources -B toonz/build \
            -DCMAKE_BUILD_TYPE=Release \
            -DCMAKE_POLICY_VERSION_MINIMUM=3.5 \
            -DCMAKE_INSTALL_PREFIX="$out" \
            -DCMAKE_SKIP_BUILD_RPATH=ON \
            -DCMAKE_INSTALL_RPATH_USE_LINK_PATH=ON \
            -Wno-policy \
            -Wno-deprecated

    runHook postConfigure
  '';

  buildPhase = ''
    runHook preBuild

    cmake --build toonz/build \
            --parallel "$NIX_BUILD_CORES"

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    # Use upstream's CMake installation rules.
    cmake --install toonz/build

    # Tahoma2D currently requires its bundled stuff directory.
    mkdir -p "$out/share/Tahoma2D"
    cp -a stuff "$out/share/Tahoma2D/stuff"

    mkdir -p "$out/bin"
    cp toonz/build/bin/tahoma2d "$out/bin/.tahoma2d-unwrapped"

    cat <<-EOF >"$out/bin/tahoma2d"
    #!${stdenv.shell}

    CONFIG_DIR="\''${XDG_CONFIG_HOME:-\$HOME/.config}/Tahoma2D"
    STUFF_DIR="\''${CONFIG_DIR}/stuff"

    if [ ! -d "\$CONFIG_DIR" ]; then
      mkdir -p "\$CONFIG_DIR"

      if [ ! -d "\$STUFF_DIR" ]; then
        cp -a "$out/share/Tahoma2D/stuff" "\$STUFF_DIR"
        chmod -R u+rw "\$STUFF_DIR"
      fi

      cat <<-VARS > "\$CONFIG_DIR/SystemVar.ini"
    [General]
    TAHOMA2DROOT="\$STUFF_DIR"
    TAHOMA2DPROFILES="\$STUFF_DIR/profiles"
    TAHOMA2DCACHEROOT="\$STUFF_DIR/cache"
    TAHOMA2DCONFIG="\$STUFF_DIR/config"
    TAHOMA2DFXPRESETS="\$STUFF_DIR/fxs"
    TAHOMA2DLIBRARY="\$STUFF_DIR/library"
    TAHOMA2DPROJECTS="\$STUFF_DIR/projects"
    TAHOMA2DSTUDIOPALETTE="\$STUFF_DIR/studiopalette"
    VARS
    fi

    exec "$out/bin/.tahoma2d-unwrapped" "\$@"
    EOF

    chmod +x "$out/bin/tahoma2d"

    install -Dm644 toonz/sources/xdg-data/org.tahoma2d.Tahoma2D.desktop "$out/share/applications/org.tahoma2d.Tahoma2D.desktop"
    install -Dm644 toonz/sources/xdg-data/tahoma2d_logo_256.png "$out/share/icons/hicolor/256x256/apps/org.tahoma2d.Tahoma2D.png"
    install -Dm644 toonz/sources/xdg-data/tahoma2d_logo_128.png "$out/share/icons/hicolor/128x128/apps/org.tahoma2d.Tahoma2D.png"
  '';

  # Ensure locally-built libraries can be found at runtime.
  qtWrapperArgs = [
    "--prefix"
    "LD_LIBRARY_PATH"
    ":"
    "${placeholder "out"}/lib/opentoonz"
  ];

  meta = {
    description = "2D and stop-motion animation software";
    homepage = "https://github.com/tahoma2d/tahoma2d";
    mainProgram = "tahoma2d";
    platforms = [ "x86_64-linux" ];
  };
})
