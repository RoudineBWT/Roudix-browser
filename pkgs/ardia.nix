{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.53";
  hash = "1z1a3c62p4zlvn8fgxf8bdxap48jr8wga1s3sdbwbj3i4n959s7p";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
