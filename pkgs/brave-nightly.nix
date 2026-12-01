{ callPackage, fetchurl }:
let
  version = "1.102.53";
  hash = "09hmx8fhjpm83yacyyqh2xhaspdlim3cg7vsg7ya143mb2rrk7xq";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  commandLineArgs = "--enable-features=BraveAIChatAgentProfile";
}
