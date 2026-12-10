{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.27";
  hash = "11v8pr058ki1jrz980yn524rlpnh9fnm2l60pidhzrdb9zaracay";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
