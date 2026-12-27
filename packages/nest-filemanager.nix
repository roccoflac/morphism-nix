{
  lib,
  stdenv,
  fetchFromGitHub,
  cmake,
  ninja,
  pkg-config,
  qt6,
  kdePackages,
  taglib,
  libarchive,
  md4c,
  libxcb,
  ffmpeg,
  ffmpegthumbnailer,
  poppler-utils,
  p7zip,
  glib,
  util-linux,
  udisks2,
  polkit,
  wl-clipboard,
  xdg-utils,
  desktop-file-utils,
}:

let
  # Optional tools Nest shells out to for thumbnails, archives, mounting,
  # clipboard access and default-app handling. Missing tools only disable
  # the corresponding feature.
  runtimeDeps = [
    ffmpeg
    ffmpegthumbnailer
    poppler-utils
    p7zip
    glib
    util-linux
    udisks2
    polkit
    wl-clipboard
    xdg-utils
    desktop-file-utils
  ];
in
stdenv.mkDerivation (finalAttrs: {
  pname = "nest-filemanager";
  version = "1.2.0";

  src = fetchFromGitHub {
    owner = "yunscryy";
    repo = "nest";
    rev = "4f30467708e58d6f4696d8c5ced1bf791dfc7e12";
    hash = "sha256-1XA9cng1rH095kVOd6U2BIFUBISfCXZxCy1NyiKU3Tg=";
  };

  strictDeps = true;

  nativeBuildInputs = [
    cmake
    ninja
    pkg-config
    qt6.wrapQtAppsHook
  ];

  buildInputs = [
    qt6.qtbase
    qt6.qtdeclarative # Quick, Controls2, Shapes, Effects, QML
    qt6.qtshadertools # qt_add_shaders / qsb
    qt6.qtsvg
    qt6.qtmultimedia
    qt6.qtwayland
    kdePackages.kwindowsystem
    taglib
    libarchive
    md4c
    libxcb
  ];

  cmakeFlags = [
    "-DCMAKE_BUILD_TYPE=Release"
  ];

  qtWrapperArgs = [
    "--prefix PATH : ${lib.makeBinPath runtimeDeps}"
  ];

  meta = {
    description = "Fast, native Material 3 Expressive file manager";
    homepage = "https://github.com/yunscryy/nest";
    license = lib.licenses.gpl3Only;
    mainProgram = "nest";
    platforms = lib.platforms.linux;
  };
})
