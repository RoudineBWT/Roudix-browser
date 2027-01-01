{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.45";
  hash = "1ivjmp593l2gispcr8s9b50lab5bgzljchnw975r88bl55y7b67r";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
