{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.22";
  hash = "1majhc6fcrwcvwx6dsv695maqbrvqiyscsw37g7w99sp3k04l6gg";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
