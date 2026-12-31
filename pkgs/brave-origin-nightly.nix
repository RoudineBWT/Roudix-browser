{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.44";
  hash = "1jzdl3xgml46vajxbqbr6ckgkv8339p9y8xmvw9ygk1jinv702qn";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
