{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.32";
  hash = "0ghyh6zghxiyx6hki1r2zskkqk1fc548spj3r79r6acdr2ja03lf";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
