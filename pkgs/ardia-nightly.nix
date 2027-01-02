{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.54-nightly.4";
  hash = "1dj5rlylmrz9gv35ggwv1a5hx6bllaj129r3snmfk9g1f6yc304n";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
