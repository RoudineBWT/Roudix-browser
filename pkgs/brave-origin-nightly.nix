{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.14";
  hash = "1k0qpv8xmqxsar3c81lcckl7gnvvkhxvfq4nn1b5q254h0xlrx7k";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
