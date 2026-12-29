{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.36";
  hash = "0dmaq4xa456ww06rf26ki7kkihy14swpz1vdg6yps1hhc0i3ls8j";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
