{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.63";
  hash = "1wg2wwsh0dbvss3q092lbfnakjxmq93bn3vk7npcb9knplqicbgs";
in
callPackage ./build-brave.nix { } {
  pname = "brave-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser-beta_${version}_amd64.deb";
}
