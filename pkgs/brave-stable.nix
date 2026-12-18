{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.67";
  hash = "0dka95sl0kvv81j1xx2h3yzip8c5shlmxr1qvbnjmpa7l68my1ic";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
