{ self, ... }:
let
  moduleKey = self.lib.mkModuleKey [
    (self.lib.mkProgramModuleKey "macbook-pro" "octetstream" "firefox")
    "theme"
  ];
in
{
  flake.modules.homeManager.${moduleKey} =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    lib.mkIf config.programs.firefox.enable {
      catppuccin.firefox.profiles.default = {
        enable = true;
        # Allow Home Manager to replace Firefox Color's settings only.
        force = true;
      };

      programs.firefox.profiles.default.extensions.packages = [
        pkgs.nur.repos.rycee.firefox-addons.firefox-color
      ];
    };
}
