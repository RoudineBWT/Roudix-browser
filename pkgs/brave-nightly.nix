{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.44";
  hash = "174mj9kbmclb9kzhn0zhd9xk97cz10h59g9f5v6jbcp8q0x9n2wv";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
