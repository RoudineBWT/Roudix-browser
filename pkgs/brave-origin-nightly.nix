{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.36";
  hash = "0nn3lc8n9mk8gv2wd77ngjmxnpbrffnwipfs5gkwkdnx66gfizvs";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
