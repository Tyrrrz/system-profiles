{ config, ... }:
{
  home-manager.users.${config.profile.primaryUserName} = {
    programs.opencode = {
      enable = true;

      cli = {
        theme = "one-dark";

        tabs = {
          mode = "off";
        };
      };
    };
  };
}
