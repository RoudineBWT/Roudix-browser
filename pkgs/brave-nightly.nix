{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.26";
  hash = "195cmklf2sp59a2k99pxl2bkd4y9113njcq9hkfidzjffbx6x8pa";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
