{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.24";
  hash = "00qmk03j7ra85gk4a9jf0vrlnx6imnjz0fi714a7a6iqc7xs3bpd";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
