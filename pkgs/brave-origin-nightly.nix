{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.13";
  hash = "12gl8hj95z5p9xvlih600sjr27j9lgvqkdxd84cf1whh676sc4yj";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
