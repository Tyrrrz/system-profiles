{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} =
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
