{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.70";
  hash = "0kgl281l77spwk6svqv0hjdbajn0nkls9rr7ll80cqhjnffmi7w6";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-beta";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-beta_${version}_amd64.deb";
}
