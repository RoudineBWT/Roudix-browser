{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.47";
  hash = "0r4s92w09217czmcgv6pxwg42gkp9dlymlywz5bn8cnc75arczj9";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
