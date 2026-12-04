{ config, ... }:
{
  home-manager.users.${config.profile.primaryUserName} =
    { ... }:
    {
      programs.micro = {
        enable = true;
      };

      # Make Micro the default text editor for the terminal
      home.sessionVariables = {
        EDITOR = "micro";
        VISUAL = "micro";
      };
    };
}
