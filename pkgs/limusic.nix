{
  lib,
  stdenv,
  fetchurl,
  dpkg,
  autoPatchelfHook,
  wrapGAppsHook3,
  webkitgtk_4_1,
  gtk3,
  glib-networking,
  librsvg,
  openssl,
  dbus,
  mpv-unwrapped,
  libayatana-appindicator,
}:
stdenv.mkDerivation (finalAttrs: {
  pname = "limusic-bin";
  version = "1.5.0";

  src = fetchurl {
    # Check the exact asset name on the release page
    url = "https://github.com/SimoHypers/limusic/releases/download/v${finalAttrs.version}/limusic_${finalAttrs.version}_amd64.deb";
    hash = "sha256-pGJ+Wz6vzc6ok0lZDSi8YaZfsyFfOngs+rTYmXsx1O0=";
  };

  nativeBuildInputs = [
    dpkg
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = [
    webkitgtk_4_1
    gtk3
    glib-networking
    librsvg
    openssl
    dbus
    mpv-unwrapped
    stdenv.cc.cc.lib
  ];

  # dlopen'd at runtime, so autoPatchelf can't discover it
  runtimeDependencies = [libayatana-appindicator];

  unpackPhase = ''
    runHook preUnpack
    dpkg-deb -x $src .
    runHook postUnpack
  '';

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r usr/* $out/
    runHook postInstall
  '';

  meta = {
    description = "Native desktop YouTube Music client";
    homepage = "https://github.com/SimoHypers/limusic";
    license = lib.licenses.gpl3Plus;
    sourceProvenance = [lib.sourceTypes.binaryNativeCode];
    mainProgram = "limusic-app"; # verify with: ls result/bin
    platforms = ["x86_64-linux"];
  };
})
