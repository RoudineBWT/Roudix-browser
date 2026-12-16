{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.66";
  hash = "1c4kwsz4yg7x3fdj9bgrkil6frl994zybx8b4nnwq54fxsh7sk94";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
