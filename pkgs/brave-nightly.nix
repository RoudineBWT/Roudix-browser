{ callPackage, fetchurl }:
let
  version = "1.102.58";
  hash = "089kmwfhmkxgbqhcis10xmrnyf6mzrqy2s99s8wp63wzva1lvd02";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  commandLineArgs = "--enable-features=BraveAIChatAgentProfile";
}
