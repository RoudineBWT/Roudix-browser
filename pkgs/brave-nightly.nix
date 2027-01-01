{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.48";
  hash = "01hkkr5vnjxnf1d66bm64vj6ldaknpq6sbrwfbv408cmch5iazmb";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
