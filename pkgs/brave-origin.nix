{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.72";
  hash = "14m849wmmxmcm2jk43dcd2h9gpdcdkrkw3yrswyiqq33sx7r5ljz";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
