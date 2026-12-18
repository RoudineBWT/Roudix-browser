{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.6";
  hash = "0mcih8smlywhpd4m39fjzadqr4ld971lkwkdjnxf7l51cpdxck3c";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
