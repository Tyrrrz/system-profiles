{ config, pkgs, ... }:
{
  home-manager.users.${config.profile.primaryUserName} =
    { config, ... }:
    {
      programs.google-chrome = {
        enable = true;
      };

      xdg.mimeApps = {
        enable = true;

        defaultApplicationPackages = [
          config.programs.google-chrome.finalPackage
        ];
      };
    };
}
