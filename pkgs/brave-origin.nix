{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.74";
  hash = "0jmzimihqqzippm1jw7sfnp4qy93hl0wzjajdp0pgvaxr1lchn74";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
