{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.31";
  hash = "04rkbkv7hf6nyivs8rlfwbkj2sciaga00za0jsadb43mqls6hrj7";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
