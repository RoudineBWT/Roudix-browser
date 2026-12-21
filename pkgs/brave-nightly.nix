{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.12";
  hash = "18269fdjri9j98mddccn0asw3br63qy2hlyqc20cgkd9h41d0qb4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
