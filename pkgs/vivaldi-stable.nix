{ stdenv, fetchurl, vivaldi, commandLineArgs ? "" }:
let
  # Updated by scripts/update-vivaldi.sh (CI)
  version = "8.3.4191.57";
  hashes = {
    x86_64-linux = "sha256-nwRt/jP66O4GgAtOoP+10hfVfjTrsyDRXOt9EvpBnKw=";
    aarch64-linux = "sha256-OmKEOXKS77BrNYCyuUeeBW338WfHFUngKsbyee8u1EU=";
  };

  system = stdenv.hostPlatform.system;
  arch = {
    x86_64-linux = "amd64";
    aarch64-linux = "arm64";
  }.${system} or (throw "Vivaldi is supported only on x86_64-linux and aarch64-linux");
in
# Reuses the nixpkgs derivation (patching, wrapper, desktop file) with our
# own version, proprietary codecs and Widevine (DRM playback).
(vivaldi.override {
  proprietaryCodecs = true;
  enableWidevine = true;
  inherit commandLineArgs;
}).overrideAttrs {
  inherit version;
  src = fetchurl {
    url = "https://downloads.vivaldi.com/stable/vivaldi-stable_${version}-1_${arch}.deb";
    hash = hashes.${system};
  };
}
