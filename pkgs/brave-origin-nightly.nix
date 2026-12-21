{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.9";
  hash = "15hcrpckwab15jnrhasndzg3xv0jijxc7alf640r1qddfcb8lcvl";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
