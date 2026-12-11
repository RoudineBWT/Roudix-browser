{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.31";
  hash = "1pgdprldx231xdv36n14bbmg4s93hyf92y6irhx9j7id6jmc4pf5";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
