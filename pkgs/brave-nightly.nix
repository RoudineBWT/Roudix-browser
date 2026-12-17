{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.49";
  hash = "1jdan59ng64j1slym201mwmcsbbbdpq67bc7srw3l86n6jrrddrn";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
