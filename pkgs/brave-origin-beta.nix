{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.71";
  hash = "17wnghh4nif5a030wp85ys95wk1al35x7h59zqyswwh9b6xakxqa";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
