{ callPackage, commandLineArgs ? "" }:
let
  version = "1.104.41";
  hash = "1rzwn7mnr849c0p8j8hn1vrbwz9xkmixg99kz6pc90895jinafgl";
in
callPackage ./build-brave.nix { } {
  pname = "brave-origin-nightly";
  inherit version hash commandLineArgs;
  url = "https://github.com/brave/brave-browser/releases/download/v${version}/brave-origin-nightly_${version}_amd64.deb";
}
