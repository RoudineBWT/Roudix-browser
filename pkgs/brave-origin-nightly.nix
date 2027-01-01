{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.48";
  hash = "0v7mdr3bkp5rlmc8ia9c0p6crs191csvg98llg8kj7ar15964jw8";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
