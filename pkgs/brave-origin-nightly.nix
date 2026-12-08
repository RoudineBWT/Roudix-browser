{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.15";
  hash = "045k3qvcvdj2n4riwvcpmnrgcw8z6vmm271xz1ddgra1pl4q8pdw";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
