{
  lib,
  stdenv,
  coreutils,
  fetchurl,
  zlib,
  libx11,
  libxext,
  libsm,
  libice,
  libxkbcommon,
  libxshmfence,
  libxfixes,
  libxt,
  libxi,
  libxcursor,
  libxscrnsaver,
  libxcomposite,
  libxdamage,
  libxtst,
  libxrandr,
  alsa-lib,
  dbus,
  cups,
  libexif,
  systemdLibs,
  libva,
  libGL,
  freetype,
  fontconfig,
  libxft,
  libxrender,
  libxcb,
  expat,
  libuuid,
  libxml2,
  glib,
  gtk3,
  pango,
  gdk-pixbuf,
  cairo,
  atk,
  at-spi2-atk,
  at-spi2-core,
  qt6,
  libdrm,
  libgbm,
  vulkan-loader,
  addDriverRunpath,
  nss,
  nspr,
  patchelf,
  makeWrapper,
  wayland,
  pipewire,
  proprietaryCodecs ? true,
  vivaldi-ffmpeg-codecs ? null,
  enableWidevine ? true,
  widevine-cdm ? null,
  commandLineArgs ? "",
  pulseSupport ? stdenv.hostPlatform.isLinux,
  libpulseaudio,
  kerberosSupport ? true,
  libkrb5,
}:

stdenv.mkDerivation rec {
  pname = "vivaldi-snapshot";
  # Weekly snapshot (nightly) channel. Updated by `scripts/update-vivaldi.sh snapshot` (CI).
  # Placeholder until the first run of the updater: it fills in version and hashes.
  version = "8.4.4254.33";

  suffix =
    {
      aarch64-linux = "arm64";
      x86_64-linux = "amd64";
    }
    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  src = fetchurl {
    url = "https://downloads.vivaldi.com/snapshot/vivaldi-snapshot_${version}-1_${suffix}.deb";
    hash =
      {
        aarch64-linux = "sha256-nG1HMRu0DY87Gf6Z44yMExVb/6sjMoyjdB1xqB6GTqw=";
        x86_64-linux = "sha256-Q7OQ66zj1uioTU1ueyt+stb3AsGMrb5lEuJ0ahy7InI=";
      }
      .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");
  };

  unpackPhase = ''
    runHook preUnpack
    ar vx $src
    tar -xvf data.tar.xz
    runHook postUnpack
  '';

  nativeBuildInputs = [
    patchelf
    makeWrapper
    qt6.wrapQtAppsHook
  ];

  dontWrapQtApps = true;

  buildInputs = [
    stdenv.cc.cc
    zlib
    libx11
    libxt
    libxext
    libsm
    libice
    libxcb
    libxkbcommon
    libxshmfence
    libxi
    libxft
    libxcursor
    libxfixes
    libxscrnsaver
    libxcomposite
    libxdamage
    libxtst
    libxrandr
    atk
    at-spi2-atk
    at-spi2-core
    alsa-lib
    dbus
    cups
    gtk3
    gdk-pixbuf
    libexif
    systemdLibs
    libva
    qt6.qtbase
    qt6.qtwayland
    freetype
    fontconfig
    libxrender
    libuuid
    expat
    glib
    nss
    nspr
    libGL
    libxml2
    pango
    cairo
    libdrm
    libgbm
    vulkan-loader
    wayland
    pipewire
  ]
  ++ lib.optional proprietaryCodecs vivaldi-ffmpeg-codecs
  ++ lib.optional pulseSupport libpulseaudio
  ++ lib.optional kerberosSupport libkrb5;

  libPath =
    lib.makeLibraryPath buildInputs
    + lib.optionalString (stdenv.hostPlatform.is64bit) (
      ":" + lib.makeSearchPathOutput "lib" "lib64" buildInputs
    )
    + ":$out/opt/vivaldi-snapshot";

  buildPhase = ''
    runHook preBuild
    echo "Patching Vivaldi binaries"
    for f in chrome_crashpad_handler vivaldi-bin vivaldi-sandbox ; do
      patchelf \
        --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
        --set-rpath "${libPath}" \
        opt/vivaldi-snapshot/$f
    done
  ''
  + lib.optionalString proprietaryCodecs ''
    ln -s ${vivaldi-ffmpeg-codecs}/lib/libffmpeg.so opt/vivaldi-snapshot/libffmpeg.so.''${version%\.*\.*}
  ''
  + ''
    echo "Finished patching Vivaldi binaries"
    runHook postBuild
  '';

  dontPatchELF = true;
  dontStrip = true;

  installPhase = ''
    runHook preInstall
    mkdir -p "$out"
    cp -r opt "$out"
    mkdir "$out/bin"
    ln -s "$out/opt/vivaldi-snapshot/vivaldi-snapshot" "$out/bin/vivaldi-snapshot"
    mkdir -p "$out/share"
    cp -r usr/share/applications "$out"/share
    if [ -d usr/share/xfce4 ]; then cp -r usr/share/xfce4 "$out"/share; fi
    substituteInPlace "$out"/share/applications/*.desktop \
      --replace-fail /usr/bin/vivaldi-snapshot vivaldi-snapshot
    local d
    for d in 16 24 32 48 64 128 256; do
      mkdir -p "$out"/share/icons/hicolor/''${d}x''${d}/apps
      ln -s \
        "$out"/opt/vivaldi-snapshot/product_logo_''${d}.png \
        "$out"/share/icons/hicolor/''${d}x''${d}/apps/vivaldi-snapshot.png
    done
    # replace bundled vulkan-loader with the NixOS-patched one to enable Vulkan ICD discovery
    rm -f $out/opt/vivaldi-snapshot/libvulkan.so.1
    ln -s "${lib.getLib vulkan-loader}/lib/libvulkan.so.1" $out/opt/vivaldi-snapshot/libvulkan.so.1

    wrapProgram "$out/bin/vivaldi-snapshot" \
      --add-flags ${lib.escapeShellArg commandLineArgs} \
      --prefix XDG_DATA_DIRS : "${addDriverRunpath.driverLink}/share:${gtk3}/share/gsettings-schemas/${gtk3.name}" \
      --prefix LD_LIBRARY_PATH : ${libPath} \
      --prefix PATH : ${coreutils}/bin \
      ''${qtWrapperArgs[@]}
  ''
  + lib.optionalString enableWidevine ''
    ln -sf ${widevine-cdm}/share/google/chrome/WidevineCdm $out/opt/vivaldi-snapshot/WidevineCdm
  ''
  + ''
    runHook postInstall
  '';

  meta = {
    description = "Browser for our Friends, powerful and personal (weekly snapshot)";
    homepage = "https://vivaldi.com";
    license = lib.licenses.unfree;
    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
    mainProgram = "vivaldi-snapshot";
    maintainers = with lib.maintainers; [
      marcusramberg
      max06
      wineee
      brw
    ];
    platforms = [
      "x86_64-linux"
      "aarch64-linux"
    ];
  };
}
