{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.38";
  hash = "0gl45kv6mvpbc2rzf0bpjw91n9dphvl87bcnpfiash88gq9csca7";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
