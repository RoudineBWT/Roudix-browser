{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.53";
  hash = "1ajrnifvkvhw7y6xnzgar2g6j4pnijd9q604sf2gam5h63vxc4a0";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
