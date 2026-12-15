{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.38";
  hash = "1yxqav8p9dgcvddpgwh5fnsc7qy3aj40vnxr2fk2g60iwzb0avd4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
