{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.72";
  hash = "1py0f1wm2glrlr9f3h5banrpcrdx50hi4srdl9rfk25aampwcfg8";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
