{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.61";
  hash = "0mvpg6p3fd5j401r77sqd83vng24lirr7ijwq1praarxysyj8fr6";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
