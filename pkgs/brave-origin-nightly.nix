{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.20";
  hash = "0j78c6qbzl351izx53arhq75sr4m5qklk1snvamq8flb5n3vpgrw";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
