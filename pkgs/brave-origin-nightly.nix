{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.12";
  hash = "1j44zpi4azwkbk643blsy66y8wpsxfa2zqv3mbd5gd3lx8awzf5g";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
