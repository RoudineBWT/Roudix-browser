{ callPackage, fetchurl }:
let
  version = "1.103.1";
  hash = "115ykvmw0bihr59d75qq4hhvcxl209zdcsqxlcchdr1mv0r1c3p0";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
