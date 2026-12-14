{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.68";
  hash = "16s24rn1icna1ah26f2s48iq8k4ysqvxcfwsss6wxrmc72wnqvgr";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
