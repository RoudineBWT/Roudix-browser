{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.60";
  hash = "0skviikyhwas1s1jc270x4kksaylpky68kiq3iyixhj2ic0d1kdl";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
