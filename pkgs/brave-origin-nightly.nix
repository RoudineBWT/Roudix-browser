{ callPackage, fetchurl }:
let
  version = "1.102.58";
  hash = "12vz9srh0x72bgb0swyll3jakgbb4m5k8msz3paz7icfm7vqpy02";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
