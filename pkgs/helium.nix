{ pkgs, version, hashes, format ? "tarball" }:
let
  inherit (pkgs) lib;
  baseUrl = "https://github.com/imputnet/helium-linux/releases/download/${version}";
  arch = if pkgs.stdenv.hostPlatform.system == "x86_64-linux" then "x86_64"
    else if pkgs.stdenv.hostPlatform.system == "aarch64-linux" then "arm64"
    else throw "Helium is supported only on x86_64-linux and aarch64-linux";
in
if format == "appimage" then
  pkgs.appimageTools.wrapType2 rec {
    pname = "helium";
    inherit version;
    src = pkgs.fetchurl {
      url = "${baseUrl}/${pname}-${version}-${arch}.AppImage";
      hash = hashes.appimage;
    };
    extraInstallCommands =
      let contents = pkgs.appimageTools.extract { inherit pname version src; };
      in ''
        install -m 444 -D ${contents}/${pname}.desktop -t $out/share/applications
        substituteInPlace $out/share/applications/${pname}.desktop \
          --replace-fail 'Exec=AppRun' 'Exec=${pname}'
        cp -r ${contents}/usr/share/icons $out/share
      '';
  }
else if format == "tarball" then
  pkgs.stdenv.mkDerivation rec {
    pname = "helium";
    inherit version;
    src = pkgs.fetchurl {
      url = "${baseUrl}/${pname}-${version}-${arch}_linux.tar.xz";
      hash = hashes.tarball;
    };
    nativeBuildInputs = with pkgs; [ autoPatchelfHook makeWrapper kdePackages.wrapQtAppsHook ];
    buildInputs = with pkgs; [
      stdenv.cc.cc.lib alsa-lib at-spi2-atk at-spi2-core atk cairo cups dbus expat
      glib gtk3 libGL libxkbcommon libgbm nspr nss pango udev libx11 libxcb
      libxcomposite libxdamage libxext libxfixes libxrandr kdePackages.qtbase
      kdePackages.qtwayland
    ];
    autoPatchelfIgnoreMissingDeps = [ "libQt5Core.so.5" "libQt5Gui.so.5" "libQt5Widgets.so.5" ];
    installPhase = ''
      runHook preInstall

      mkdir -p $out/bin $out/share/applications $out/share/helium
      cp -r . $out/share/helium
      install -m 444 -D ${pname}.desktop $out/share/applications/${pname}.desktop
      makeWrapper $out/share/helium/${pname} $out/bin/${pname} \
        --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath (with pkgs; [
          libGL libva pipewire libpulseaudio wayland vulkan-loader libsecret
        ])} \
        --suffix PATH : ${lib.makeBinPath [ pkgs.xdg-utils ]}
      mkdir -p $out/share/icons/hicolor/256x256/apps
      ln -s $out/share/helium/product_logo_256.png $out/share/icons/hicolor/256x256/apps/helium.png

      runHook postInstall
    '';
    meta = {
      description = "Privacy-focused Chromium-based web browser";
      homepage = "https://github.com/imputnet/helium";
      platforms = [ "x86_64-linux" "aarch64-linux" ];
      mainProgram = "helium";
    };
  }
else
  throw "Unknown Helium package format: ${format}"
