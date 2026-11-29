{ config, ... }:
{
  home-manager.users.${config.profile.primaryUserName} = {
    programs.opencode = {
      enable = true;

      tui = {
        theme = "one-dark";
      };
    };
  };
}
