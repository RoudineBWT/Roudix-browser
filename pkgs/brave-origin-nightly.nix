{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.22";
  hash = "059w5pk1kr1jl6xqkpka7jvqhcl0jkj46arjy5h5hcc40mx5g00c";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
