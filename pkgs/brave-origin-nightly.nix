{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.28";
  hash = "18mq7qg6wls9a0g0l586flkjavbgidzn3dkns9ri0qjncb3wiygr";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
