{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.54";
  hash = "05130vrv2sz8g2v9kzz1rwz3pqps50ag20sya85hlgd8bsw5x9hp";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
