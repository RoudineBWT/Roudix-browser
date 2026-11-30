{ callPackage, fetchurl }:
let
  version = "1.102.49";
  hash = "0abkdvnxc5q3y4h6r3b93apbvgsqazf9556p1n069gbi2lxa04nr";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
