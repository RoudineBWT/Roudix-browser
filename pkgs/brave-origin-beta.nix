{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.53";
  hash = "10f3rqm26c05pmscj0l3a7lxj4sxczbcwxa7w5s05vgx5x28klxp";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
