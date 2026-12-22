{ callPackage, commandLineArgs ? "" }:
let
  # Updated by scripts/update-ardia.sh (CI)
  version = "0.2.53-nightly.4";
  hash = "1jqh59hl6hw24kj1jamgj323x386pahva62rmp2sjmy7na9pmnlg";
in
callPackage ./build-ardia.nix { } {
  pname = "ardia-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/ardia-browser/ardia/releases/download/v${version}/Ardia-${version}-linux-x64.deb";
}
