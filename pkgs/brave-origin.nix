{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.62";
  hash = "01npdp6g2q97fa11sfg93kb7qkyzajh0k6mmwq523p99wl57fgq4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
