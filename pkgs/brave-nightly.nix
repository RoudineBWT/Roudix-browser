{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.20";
  hash = "0v5wfjdv3ccbjj68833n7ah8ai24gwni01wp32lhgj9s1c5yqvsm";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
