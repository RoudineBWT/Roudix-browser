{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.6";
  hash = "1bg1q1dvh7504wns8fpmicjl1z52z6qqqgp651h2nw7dy4cgi8la";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
