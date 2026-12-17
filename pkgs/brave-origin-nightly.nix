{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.49";
  hash = "0aswpr8wgrzaakfp15ydvmgipms3r6qz923z8dfb2srirzjfpkw4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
