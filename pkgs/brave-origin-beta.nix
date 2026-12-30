{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.59";
  hash = "0ar51xiaasnwcv679y13y6cd79vp8c6iq0hvmf1b1ay2pksgn5n3";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
