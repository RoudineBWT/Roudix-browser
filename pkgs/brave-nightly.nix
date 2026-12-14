{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.36";
  hash = "0khf307krks12pd5aczk8899q39mn7viw0sqkqblq2bhzxj5p839";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
