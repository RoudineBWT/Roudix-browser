{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.52";
  hash = "0kjymn7110d7cigpyfbixg3b6dhal50p87ydqn3vlsknq6xnw0j1";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
