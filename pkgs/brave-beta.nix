{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.71";
  hash = "18kcbvi185924d73jjl4qm9qbmbckcdsjvkkn36ym2kqz4smicxq";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
