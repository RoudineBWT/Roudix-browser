{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.16";
  hash = "0302yqrx88z2k3ydax8lpp6vwaxrdhc1q4rawd4h2d0z4y13ckbr";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
