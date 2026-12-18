{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.67";
  hash = "11l4dr526kz8y78cmf30ic4pnkln3vrjgnaq1vipads39ma8qjkv";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
