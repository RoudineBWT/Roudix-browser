{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.54";
  hash = "0aimsjz87da930j25kcyg5ivc5kpn18qq9h6fj1211qc8h92iq5x";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
