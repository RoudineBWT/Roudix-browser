{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.55";
  hash = "1c585sng8787hsfn7chxzp899d8y06d42fv10rkym3w166ybg9gp";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
