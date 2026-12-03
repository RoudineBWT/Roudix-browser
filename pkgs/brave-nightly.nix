{ callPackage, fetchurl }:
let
  version = "1.103.1";
  hash = "10fqbpx1xff60dcvb31mb09iihfiy3qz9db4gyvngkdhrmhijpqk";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  commandLineArgs = "--enable-features=BraveAIChatAgentProfile";
}
