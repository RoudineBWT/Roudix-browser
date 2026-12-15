{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.43";
  hash = "039iryh2qswbwxdj156kmjz1silvbih1z4jxm9si1hyvri3987x3";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
