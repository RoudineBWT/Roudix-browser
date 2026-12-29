{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.36";
  hash = "007yfzrzjgwihn05pqgwc5bwnl31bsbasl2h2d2mvxfiaz38fshv";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
