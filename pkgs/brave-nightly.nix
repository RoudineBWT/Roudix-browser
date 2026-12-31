{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.42";
  hash = "18aspjbwawhxz1a6qvv637nfj7a8r35zwxnplhx3wnwx3mbqnbff";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
