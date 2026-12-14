{
  description = "Roudix Browser: Brave channels, Ardia, Vivaldi (stable and snapshot) and rolling Helium packages";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs = { self, nixpkgs, flake-utils }:
    let
      browserOverlay = final: prev:
        (if prev.stdenv.hostPlatform.system == "x86_64-linux" then {
          brave-nightly = final.callPackage ./pkgs/brave-nightly.nix { };
          brave-beta = final.callPackage ./pkgs/brave-beta.nix { };
          brave-origin-nightly = final.callPackage ./pkgs/brave-origin-nightly.nix { };
          brave-stable = final.callPackage ./pkgs/brave-stable.nix { };
          brave-origin = final.callPackage ./pkgs/brave-origin.nix { };
          brave-origin-beta = final.callPackage ./pkgs/brave-origin-beta.nix { };
          ardia = final.callPackage ./pkgs/ardia.nix { };
          ardia-nightly = final.callPackage ./pkgs/ardia-nightly.nix { };
        } else { }) // {
          # x86_64 and aarch64; unfree
          vivaldi-stable = final.callPackage ./pkgs/vivaldi-stable.nix { };
          vivaldi-snapshot = final.callPackage ./pkgs/vivaldi-snapshot.nix { };
        };
    in
    flake-utils.lib.eachSystem [ "x86_64-linux" "aarch64-linux" ] (system:
      let
        pkgs = import nixpkgs {
          inherit system;
          overlays = [ browserOverlay ];
          config.allowUnfreePredicate = pkg:
            builtins.elem (nixpkgs.lib.getName pkg) [ "vivaldi" "vivaldi-snapshot" "widevine-cdm" ];
        };
        heliumData = import ./browsers/helium/versions.nix;
        heliumHashes = heliumData.systems.${system};
        heliumAppImage = import ./pkgs/helium.nix { inherit pkgs;
          version = heliumData.version;
          hashes = heliumHashes;
          format = "appimage";
        };
        heliumTarball = import ./pkgs/helium.nix { inherit pkgs;
          version = heliumData.version;
          hashes = heliumHashes;
          format = "tarball";
        };
        bravePackages = if system == "x86_64-linux" then {
          brave-nightly = pkgs.brave-nightly;
          brave-beta = pkgs.brave-beta;
          brave-origin-nightly = pkgs.brave-origin-nightly;
          brave-stable = pkgs.brave-stable;
          brave-origin = pkgs.brave-origin;
          brave-origin-beta = pkgs.brave-origin-beta;
        } else { };
        ardiaPackages = if system == "x86_64-linux" then {
          ardia = pkgs.ardia;
          ardia-nightly = pkgs.ardia-nightly;
        } else { };
      in {
        packages = bravePackages // ardiaPackages // {
          vivaldi-stable = pkgs.vivaldi-stable;
          vivaldi-snapshot = pkgs.vivaldi-snapshot;
          helium = heliumTarball;
          helium-appimage = heliumAppImage;
          helium-tarball = heliumTarball;
          default = heliumTarball;
        };
      }
    ) // {
      overlays.default = browserOverlay;
      nixosModules.default = { ... }: {
        nixpkgs.overlays = [ browserOverlay ];
        imports = [ ./modules/brave-browser.nix ./modules/ardia-browser.nix ];
      };
    };
}
