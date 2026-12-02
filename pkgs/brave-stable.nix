{ callPackage, fetchurl }:
let
  version = "1.100.62";
  hash = "0mbi2g5fi8nl5nyl8qbpm4aa829rp1xif0svwpzixsmxkh8k6yg2";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
