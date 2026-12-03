{ config, pkgs, ... }:
{
  home-manager.users.${config.profile.primaryUserName} =
    { config, ... }:
    {
      programs.google-chrome = {
        enable = true;
      };

      # Make Chrome the default web browser
      xdg.mimeApps = {
        enable = true;

        defaultApplicationPackages = [
          config.programs.google-chrome.finalPackage
        ];
      };
    };
}
