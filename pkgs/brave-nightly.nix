{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.24";
  hash = "0xams6dfglphs19xj06gcr7hdnlnvbm9rbv2gv8hpr2kvaj5j7kc";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
