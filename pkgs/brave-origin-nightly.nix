{ callPackage, fetchurl }:
let
  version = "1.103.4";
  hash = "1rl2y0hh3157403mg78fd51b1aljinf6xpyx6dvmc3hxy1s3cgiz";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
