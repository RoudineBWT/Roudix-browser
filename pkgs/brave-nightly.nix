{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.18";
  hash = "1frazrkz3dh9cfrymfcg5gv50ylv6s1c7x27a2590pxf6f92g76h";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
