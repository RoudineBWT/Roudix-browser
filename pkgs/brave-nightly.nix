{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.32";
  hash = "0l2n6ri779r11qrxsga6pwmsxrhjlkypdzhds6mqb229yxrawg7p";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
