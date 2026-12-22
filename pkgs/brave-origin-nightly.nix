{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.16";
  hash = "0gh6lfa889fbd2zv45yfdg983a7hvhnyafkk9yfgygg9a0w9n0hx";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
