{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.28";
  hash = "0a2h76z0m91wpvnvslgkw05bn5vbzyshpqp84h1l81r89mch6knh";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
