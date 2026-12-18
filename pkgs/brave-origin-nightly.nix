{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.3";
  hash = "1qxw4jhkrmvscwc5kin0rp6vj03f1781h0g1bx48wj61i0p7rw4z";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
