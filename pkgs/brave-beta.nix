{ callPackage, fetchurl }:
let
  version = "1.102.61";
  hash = "1n1y7p4qhpfifbfcijb1np31zjncqgapsdxb848psb43hmrh15l2";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
