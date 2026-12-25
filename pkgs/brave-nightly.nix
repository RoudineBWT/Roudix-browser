{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.28";
  hash = "008xp6sjq1xs83xnbps8lpyyv7cl3qqhhxr76r4v93619c9lshbx";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
