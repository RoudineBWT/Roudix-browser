{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.66";
  hash = "012vczvjgzjjmyixshnahz39sxb8zc9nvcm58n9xrxihnz76l31v";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
