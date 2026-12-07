{ config, lib, pkgs, ... }:

with lib;

let
  # Helper to generate the module for a specific Brave channel
  makeBraveModule = { name, description, pkgName, policyDir }:
    let
      cfg = config.programs.${name};
      defaultPackage = pkgs.${pkgName} or (throw "Package ${pkgName} not found in pkgs");
    in
    {
      options.programs.${name} = {
        enable = mkEnableOption description;

        package = mkOption {
          type = types.package;
          default = defaultPackage;
          defaultText = literalExpression "pkgs.${pkgName}";
          description = "The ${description} package to use.";
        };

        extensions = mkOption {
          type = types.listOf types.str;
          default = [];
          description = ''
            List of extension IDs to install.
          '';
        };

        commandLineArgs = mkOption {
          type = types.listOf types.str;
          default = [];
          description = ''
            List of command line arguments to pass to the browser.
          '';
        };

        extraOpts = mkOption {
          type = types.attrs;
          default = {};
          description = ''
            Extra application policies to be written to
            <filename>${policyDir}/managed/${name}.json</filename>.
          '';
        };

        defaultSearchProviderEnabled = mkOption {
          type = types.bool;
          default = true;
          description = "Enable the default search provider.";
        };

        defaultSearchProviderSearchURL = mkOption {
          type = types.str;
          default = "https://search.brave.com/search?q={searchTerms}";
          description = "Search URL for the default search provider.";
        };

        defaultSearchProviderSuggestURL = mkOption {
          type = types.str;
          default = "https://search.brave.com/api/suggest?q={searchTerms}";
          description = "Suggest URL for the default search provider.";
        };

        homepageLocation = mkOption {
          type = types.nullOr types.str;
          default = null;
          description = "Homepage URL.";
        };
      };

      config = mkIf cfg.enable {
        # Passed to the package itself: the .desktop launchers point at its own
        # wrapper, so an outer wrapper would be skipped when started from a menu.
        environment.systemPackages = [
          (if cfg.commandLineArgs != [] then
            cfg.package.override { commandLineArgs = lib.escapeShellArgs cfg.commandLineArgs; }
          else
            cfg.package)
        ];

        environment.etc."${policyDir}/managed/${name}.json".text = builtins.toJSON (
          {
            ExtensionInstallForcelist = cfg.extensions;
            DefaultSearchProviderEnabled = cfg.defaultSearchProviderEnabled;
            DefaultSearchProviderSearchURL = cfg.defaultSearchProviderSearchURL;
            DefaultSearchProviderSuggestURL = cfg.defaultSearchProviderSuggestURL;
          }
          // (optionalAttrs (cfg.homepageLocation != null) {
            HomepageLocation = cfg.homepageLocation;
            HomepageIsNewTabPage = false;
          })
          // cfg.extraOpts
        );
      };
    };

in
{
  imports = [
    (makeBraveModule {
      name = "brave-nightly";
      description = "Brave Browser Nightly";
      pkgName = "brave-nightly"; # This expects the overlay/input to provide it in pkgs
      policyDir = "brave/policies"; 
    })
    (makeBraveModule {
      name = "brave-beta";
      description = "Brave Browser Beta";
      pkgName = "brave-beta";
      policyDir = "brave/policies";
    })
    (makeBraveModule {
      name = "brave-origin-nightly";
      description = "Brave Origin Nightly";
      pkgName = "brave-origin-nightly";
      policyDir = "brave/policies";
    })
    (makeBraveModule {
      name = "brave-origin-beta";
      description = "Brave Origin Beta";
      pkgName = "brave-origin-beta";
      policyDir = "brave/policies";
    })
    (makeBraveModule {
      name = "brave-origin";
      description = "Brave Origin";
      pkgName = "brave-origin";
      policyDir = "brave/policies";
    })
    (makeBraveModule {
      name = "brave-stable";
      description = "Brave Browser Stable";
      pkgName = "brave-stable";
      policyDir = "brave/policies";
    })
  ];
}
