{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.43";
  hash = "0yqy5wk23fxwqll79y9b3y6dkxdgbn9rwv5410wsg4fczg3za007";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
