{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.10";
  hash = "1pi6plj3333c4948dzabzg7ly6z11kzr3iz9ix875fvl2pghdnsp";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
