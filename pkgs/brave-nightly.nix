{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.37";
  hash = "02ybvlbgj5f8zmjbwxsm3h1q3l85cs8wwgmmiahzjy5p4l2bcsw4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
