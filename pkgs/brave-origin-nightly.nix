{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.33";
  hash = "0qj8b6ipx53bd7bghqk3mgfifrz1x96jmwn67raarv4qi5lwjm51";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
