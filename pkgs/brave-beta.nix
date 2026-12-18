{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.51";
  hash = "0lkrfiaw2f276w4ps03a3gfda6bakwjps4cknnzc3lprs1mfg2dh";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
