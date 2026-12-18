{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.4";
  hash = "14hjp61hpzyscv5chmyq010s5vl0qjvd1a1hqklz4afg3yzawa9y";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
