{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.1";
  hash = "1kzky50lnqmp9d1gv1y690y410n8fmgh9j82x010yc2pr2mm8qhc";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
