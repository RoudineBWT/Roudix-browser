{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.20";
  hash = "0rg8n6f2rf9ra0g7qjy8swlc0kmxqyamsyfhny5qcsw3z43h5qwl";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
