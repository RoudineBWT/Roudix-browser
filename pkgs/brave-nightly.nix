{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.47";
  hash = "1v9f49sfk9137md01a4iadji8qrhi6dqrsinn8k4j4pd6v33bg1s";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
