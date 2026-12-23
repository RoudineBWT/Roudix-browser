{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.53-nightly.8";
  hash = "08iypaq9q4j2gzwfgslcyhb8gv0k6d1i2wa6ip4qll60qb6xck0a";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
