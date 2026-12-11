{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.28";
  hash = "1ic7dz0fwgany2dcbpli767rmdsfw86il3in14nka0qfxgw9d1n1";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
