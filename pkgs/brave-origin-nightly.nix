{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.11";
  hash = "1vxragn15nxshvk3qwjkcbln53j1pdfrhnh73h77j6p7f0y6p395";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
