{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.58";
  hash = "1b8x7fxmmpff95glbywlj6ls3k1lag04x40lx48vjikdn84mm9qm";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
