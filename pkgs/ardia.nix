{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.50";
  hash = "1avv8p3l5hckq0zdbn2v25sqqw7xnvcnmcx9wn6zi0wywlqfbmjb";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
