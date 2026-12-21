{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.9";
  hash = "18rps0qavwkl9wlzxah8hx4gj374mb5ahkiq5pk38zggf1f0wbcz";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
