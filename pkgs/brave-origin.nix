{ callPackage, fetchurl }:
let
  version = "1.100.62";
  hash = "0frh6d7nrnn1za5k3byrx414z1srszgv189wak4f69s4ym7fmkl6";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
