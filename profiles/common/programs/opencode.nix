{ config, ... }:
{
  home-manager.users.${config.profile.primaryUserName} = {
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
