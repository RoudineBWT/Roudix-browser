{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.1";
  hash = "1m0vyh7jqc09bdfwj2jp3fkh1ycwnmmz6yx3rrz6nw91f1ddrxw0";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
