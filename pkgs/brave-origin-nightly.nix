{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.10";
  hash = "011ldc6zraxic2d3nlrpr9i46rhahwy1v76xncdimaha33wdp394";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
