{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.26";
  hash = "0i48w0y1g3jdfp80lxljrfmwb32w7z6spfcwwl7an5miiadqwmd7";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
