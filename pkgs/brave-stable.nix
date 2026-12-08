{ callPackage, commandLineArgs ? "" }:
let
  version = "1.101.63";
  hash = "15h3cpgfc80y4z6pzpm28pfciff98gg10pzxyp8pcag220d3pcwd";
in
callPackage ./build-brave.nix { } {
  pname = "brave-stable";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-browser_${version}_amd64.deb";
}
