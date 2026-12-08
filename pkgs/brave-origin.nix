{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.63";
  hash = "0j7nz6spwcc63f3gab2x5syjyz33klr9n99lw6ay97hmpi1gpfn4";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
