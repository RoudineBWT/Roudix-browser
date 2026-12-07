{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.63";
  hash = "1k8pp79x032rb2r09w9gjk8dqi5f3j11bpr62pw23fpmbhcbc9md";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
