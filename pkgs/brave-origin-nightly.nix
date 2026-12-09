{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.23";
  hash = "1bx61yxnldpvggckz3h8m39zijnixflgqy45ma9v0jmly77xpk4m";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
