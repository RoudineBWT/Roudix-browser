{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.41";
  hash = "1mfwklfhqn262p8vqgixnwpyinsx1pgajc437z3j7f5as4k09k66";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
