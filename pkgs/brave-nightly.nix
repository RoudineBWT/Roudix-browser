{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.11";
  hash = "05drr2g8g66mybnjz592051qskjk1mw7mp2jdjq3jl7q5j7rr2sm";
in
callPackage ./build-brave.nix { } {
  pname = "brave-nightly";
  inherit version hash;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-nightly_${version}_amd64.deb";
  inherit commandLineArgs;
  extraFeatures = [ "BraveAIChatAgentProfile" ];
}
