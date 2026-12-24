{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.21";
  hash = "0vw32dvx5nfwnb811vyhk1lh52nr3l5kp49ahv7hkpi9hkiiaikx";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
