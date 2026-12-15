{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.69";
  hash = "0n5kx54k19yfma15lkh36shnggb9skalmxi82xi6l4nrnww1mfq4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
