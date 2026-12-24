{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.24";
  hash = "0qx5x7a8sj3hghs75ymz1inyr1gh3gnjcwczal3wcipf7p3155kd";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
