{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.70";
  hash = "0ijgb4vjx4w1y68lirp4aqhvk3blprannizbgcxwjp7dfrvwp8xk";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
