{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.58";
  hash = "0igw15kdz05fjkgm4jlm3048fnhvzinqf1ra8kq598g591y0wvvq";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
