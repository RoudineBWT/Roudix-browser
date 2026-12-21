{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.53-nightly.3";
  hash = "09sjzlps1n3gq80hg80i43mvmryx5mn4b4xjr3bn0c62m5cmfsig";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
