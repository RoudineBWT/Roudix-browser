{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.66";
  hash = "0jhknpp45azqq3b202vbz1gh7vdh28mn35sqb719m2i7cmik9pvh";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
