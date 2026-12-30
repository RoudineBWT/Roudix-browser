{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.40";
  hash = "1wdb5wzh1jyix5br7jm92q0bqj98glgvb6y4c7655sy9aq3v9y6s";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
