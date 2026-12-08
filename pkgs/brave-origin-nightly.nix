{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.19";
  hash = "16wm7y2a8ljcm613h86yb67wd1f7mx2b5qqlqwwfpcgn6wsyl8y6";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
