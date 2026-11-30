{ callPackage, fetchurl }:
let
  version = "1.102.49";
  hash = "0p2yph2w9a0sbg0sh7pmbg945rsrlyzsxc9dfmxrn823wqmp6gci";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  commandLineArgs = "--enable-features=BraveAIChatAgentProfile";
}
