{ config, pkgs, ... }:
{
  home-manager.users.${config.profile.primaryUserName} =
    { config, ... }:
    {
      programs.libreoffice = {
        enable = true;
      };

      # Make LibreOffice the default office suite
      xdg.mimeApps = {
        enable = true;

        defaultApplicationPackages = [
          config.programs.libreoffice.package
        ];
      };
    };
}
