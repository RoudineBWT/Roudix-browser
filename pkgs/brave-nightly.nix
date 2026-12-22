{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.14";
  hash = "0zqbynkr7b0whfl2dqc2klfmqz6nwwx1fa4lxkz4kvxxrxh264cy";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
