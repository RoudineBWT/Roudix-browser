{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.4";
  hash = "14jnqd6qvjz1r17dlw5p83ykjncxw6065n3n0130kgn4fj6r14hn";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
