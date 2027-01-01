{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.45";
  hash = "0n0zl35ww3492cypyzx60m4xlmnhf3bdxwwby1wamvdl7ad82f5f";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
