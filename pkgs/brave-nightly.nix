{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.27";
  hash = "013151zacf4mf6fsx75il7rqv5y1bk7by2sl2pn20369a4gmaqc8";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
