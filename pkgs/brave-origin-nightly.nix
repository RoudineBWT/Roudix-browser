{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.42";
  hash = "0iadnhpcba67wbw8n551z33s9ba7gyhx7qnm8jza7rjdlv3hx1i0";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
