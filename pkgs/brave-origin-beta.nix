{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.55";
  hash = "0kwkkvj5m1aazgkzy91dbwn4x7h0wm84d608wc7zjmzj04lizis6";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
