{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.65";
  hash = "0msp4pg726dfd63vgy5459ch5srb5qf7591mxpld2p0hidmk4j0d";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
