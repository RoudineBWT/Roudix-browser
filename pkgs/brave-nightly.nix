{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.48";
  hash = "0mnpi5k8r8dn71q3fa9f2vais3kwl6qy922xw15bjv305i7k8dkc";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
