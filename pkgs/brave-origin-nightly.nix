{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.24";
  hash = "0qz2fq1aibqqf3gxls6ybf44rnb0fk75ksf99dg797nv67i6hcvm";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
