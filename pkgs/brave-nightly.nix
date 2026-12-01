{ callPackage, fetchurl }:
let
  version = "1.102.52";
  hash = "15959wpmd5lli9nky4hvh7iazbp6dsc86krm7n997kl186869wzs";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  commandLineArgs = "--enable-features=BraveAIChatAgentProfile";
}
