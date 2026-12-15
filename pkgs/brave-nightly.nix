{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.41";
  hash = "179mlp3cqlp1zg6yjv4zdvkiblp5sl09wghgznvvxglcmzpppg5g";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
