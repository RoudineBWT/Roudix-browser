{ callPackage, fetchurl }:
let
  version = "1.101.59";
  hash = "17cd1l5m792fv2xq8ljzfd6m89f1ybwr0lj6g5gm3d1q6k9ma3cy";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
