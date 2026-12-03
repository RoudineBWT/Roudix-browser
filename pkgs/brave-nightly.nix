{ callPackage, fetchurl }:
let
  version = "1.103.4";
  hash = "1yv4yp0x2y5p5brczsh0j7gk37zcbymlfs5h0bskshiw0lmg216b";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  commandLineArgs = "--enable-features=BraveAIChatAgentProfile";
}
