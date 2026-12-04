{ self, ... }:
let
  hostname = "macbook-pro";
  username = "octetstream";
  userModuleKey = self.lib.mkUserModuleKey hostname username;
in
{
  flake.modules.homeManager.${userModuleKey} = { ... }: {
    imports = [ self.modules.homeManager.catppuccin ];

    catppuccin = {
      # Enable Catppuccin, but only for explicitly enabled integrations.
      enable = true;
      autoEnable = false;

      flavor = "mocha";
      accent = "blue";
    };
  };
}
