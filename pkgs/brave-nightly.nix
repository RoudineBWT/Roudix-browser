{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.15";
  hash = "14g59ncpqmna7v556gz54vv303rk1p12lrnrg72wq2mg151wzkby";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
