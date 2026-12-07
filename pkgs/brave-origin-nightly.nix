{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.14";
  hash = "115876bk90zfvaycziawbv26r342pxcxwz3mvxb5x2wbmyx422p7";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
