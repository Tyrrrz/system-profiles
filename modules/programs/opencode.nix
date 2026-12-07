{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    programs.opencode = {
      enable = true;

      cli = {
        theme = {
          name = "one-dark";
          mode = "system";
        };

        tabs = {
          mode = "off";
        };
      };
    };
  };
}
