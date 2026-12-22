{ ... }:
{
  perSystem =
    {
      config,
      pkgs,
      ...
    }:
    {
      # Common developer tooling. We also use this in the CI.
      devShells.default = pkgs.mkShell {
        packages = config.pre-commit.settings.enabledPackages;
        shellHook = config.pre-commit.installationScript;
      };

      pre-commit = {
        check.enable = true;
        settings = {
          # pre-commit's test suite pulls in heavy toolchains (dotnet,
          # coursier, ...) that are not always available in the binary
          # cache. We only need the tool itself.
          package = pkgs.pre-commit.overridePythonAttrs {
            doCheck = false;
            nativeCheckInputs = [ ];
            preCheck = "";
            dontUsePytestCheck = true;
          };
          excludes = [
          ];
          hooks = {
            shfmt = {
              enable = true;
              raw.entry = " --indent 2";
            };
            nixfmt.enable = true;
            deadnix.enable = true;
            shellcheck.enable = true;
            trim-trailing-whitespace.enable = true;
            check-executables-have-shebangs.enable = true;
          };
        };
      };
    };
}
