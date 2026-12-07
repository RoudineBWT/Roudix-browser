{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.62";
  hash = "1ldnxyq2n3rqir1lc165wx0y506wzq8qnsn8vqd7wb2wag0kfpkq";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
