{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.33";
  hash = "116wa5ss4a0chfvx6c57yrpxzmgjkmmyhg9zw85z5w6ryhdcix8x";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
