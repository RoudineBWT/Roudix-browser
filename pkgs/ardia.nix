{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.51";
  hash = "0ssa3v1gbjs8h0b00snkmil2v14hd8j6j80rzh6dafwxh383xnnk";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
