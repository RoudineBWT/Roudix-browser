{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.20";
  hash = "18la1ahd9i6zhr3sv3932yfswp69d2q2dryfcrqj54jmi0iz0rcg";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
