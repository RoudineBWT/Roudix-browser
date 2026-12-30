{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.40";
  hash = "1km5dpjcmmszzsjs2d64b1dg872n3d3m3m02wb1kcds06hxid0r7";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
