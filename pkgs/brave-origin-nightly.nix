{ callPackage, fetchurl }:
let
  version = "1.103.9";
  hash = "0s5fkyqx8w63773x4hp7kdyx3nj62y09i6m0i1w3sgap7pks6a0w";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
