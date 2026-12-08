{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.19";
  hash = "0gyard58j6ikcx88wz1480iw4m5rpbc5sjndn727ls3yx4lca7f2";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
