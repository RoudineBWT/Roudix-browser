{ callPackage, commandLineArgs ? "" }:
let
  version = "1.102.73";
  hash = "1wgzdf7awv00skp0nv80m568z5ygbbxljxzkfh8d7rp5fzv7mjcz";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
