{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.52-nightly.7";
  hash = "1yx6qdwhf63q81fcy7bysml4vbmwgvlh2y269vzcb39xlbc3k5zp";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
