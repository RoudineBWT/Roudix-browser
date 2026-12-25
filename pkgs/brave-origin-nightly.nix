{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.25";
  hash = "077b0gv1rq3y7kl6rz27jkq58hr7vycpb61hd504r0q8q2sfs201";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
