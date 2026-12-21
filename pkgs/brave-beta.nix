{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.52";
  hash = "0k8wmwszkb2dcswqf65s37b60n74r13bc8m4q8an5bspsr1saiii";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
