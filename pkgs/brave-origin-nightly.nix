{ callPackage, commandLineArgs ? "" }:
let
  version = "1.103.44";
  hash = "0k48a54483dpdcb4az353lyi1qa1p8680mav9zfc4a5k4bqk59d2";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
