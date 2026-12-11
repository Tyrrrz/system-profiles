{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} =
    { ... }:
    {
      programs.micro = {
        enable = true;

        settings = {
          clipboard = "terminal";
          scrollbar = true;
          softwrap = true;
          wordwrap = true;
        };
      };

      # Make Micro the default text editor for the terminal
      home.sessionVariables = {
        EDITOR = "micro";
        VISUAL = "micro";
      };
    };
}
