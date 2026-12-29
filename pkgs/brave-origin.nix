{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.73";
  hash = "0x0rq1x3ryc2svhgbjmaxhsbavd5837rf5m7s510j7ybiihyrpji";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin_${version}_amd64.deb";
}
