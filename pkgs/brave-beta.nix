{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.67";
  hash = "1q3p7g9ndhclviwppapvnxrv7y0cn9zs06r1xc69y5zfb2j6m7wm";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
