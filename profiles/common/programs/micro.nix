{ config, pkgs, ... }:
{
  home-manager.users.${config.profile.primaryUserName} =
    { config, ... }:
    {
      programs.micro = {
        enable = true;
      };

      # Make Micro the default text editor
      xdg.mimeApps = {
        enable = true;

        defaultApplicationPackages = [
          config.programs.micro.package
        ];
      };

      # Make Micro the default text editor for the terminal
      home.sessionVariables = {
        EDITOR = "micro";
        VISUAL = "micro";
      };
    };
}
