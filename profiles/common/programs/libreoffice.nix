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

        # Set associations explicitly because by default Libre Office
        # wants to open a bunch of unrelated file types as well.
        defaultApplications = {
          "application/msword" = "writer.desktop";
          "application/rtf" = "writer.desktop";
          "application/vnd.oasis.opendocument.text" = "writer.desktop";
          "application/vnd.openxmlformats-officedocument.wordprocessingml.document" = "writer.desktop";
          "application/vnd.ms-excel" = "calc.desktop";
          "application/vnd.oasis.opendocument.spreadsheet" = "calc.desktop";
          "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet" = "calc.desktop";
          "application/vnd.ms-powerpoint" = "impress.desktop";
          "application/vnd.oasis.opendocument.presentation" = "impress.desktop";
          "application/vnd.openxmlformats-officedocument.presentationml.presentation" = "impress.desktop";
          "application/vnd.oasis.opendocument.graphics" = "draw.desktop";
          "application/vnd.oasis.opendocument.database" = "base.desktop";
          "application/vnd.oasis.opendocument.formula" = "math.desktop";
        };
      };
    };
}
