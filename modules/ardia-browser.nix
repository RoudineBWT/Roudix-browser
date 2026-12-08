{ config, lib, pkgs, ... }:

with lib;

let
  makeArdiaModule = { name, description, pkgName }:
    let
      cfg = config.programs.${name};
    in
    {
      options.programs.${name} = {
        enable = mkEnableOption description;

        package = mkOption {
          type = types.package;
          default = pkgs.${pkgName} or (throw "Package ${pkgName} not found in pkgs");
          defaultText = literalExpression "pkgs.${pkgName}";
          description = "The ${description} package to use.";
        };

        commandLineArgs = mkOption {
          type = types.listOf types.str;
          default = [ ];
          description = "Command line arguments passed to the browser.";
        };
      };

      config = mkIf cfg.enable {
        # Passed to the package itself: the .desktop launchers point at its own
        # wrapper, so an outer wrapper would be skipped when started from a menu.
        environment.systemPackages = [
          (if cfg.commandLineArgs != [ ] then
            cfg.package.override { commandLineArgs = escapeShellArgs cfg.commandLineArgs; }
          else
            cfg.package)
        ];
      };
    };
in
{
  imports = [
    (makeArdiaModule { name = "ardia"; description = "Ardia Browser"; pkgName = "ardia"; })
    (makeArdiaModule { name = "ardia-nightly"; description = "Ardia Browser Nightly"; pkgName = "ardia-nightly"; })
  ];
}
