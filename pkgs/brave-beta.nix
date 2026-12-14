{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.68";
  hash = "19fnywxbpv8fjm4s8q2lkn4d1pih8qmjxs28pkhfg11083474vcq";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
