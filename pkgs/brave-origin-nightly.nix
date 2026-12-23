{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.18";
  hash = "1dsh5lc3q9gqi045l7f76cblm2f4na1r581r5jgf2g9hfyrw4r4d";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
