{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.44";
  hash = "0bbk5g06y6l54q57fyhlym4gv0ls5czx11w6r4r50wifg0iwgapp";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
