{ callPackage, fetchurl }:
let
  version = "1.102.52";
  hash = "16l4k5h4dzj598d9d0xb6m0dc4bv9v8l011k91h9slxhfrw3yfck";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
