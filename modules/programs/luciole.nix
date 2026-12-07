{
  config,
  lib,
  pkgs,
  ...
}:
{
  home-manager.users.${config.host.primaryUser} =
    { config, ... }:
    {
      programs.luciole = {
        enable = true;

        settings = {
          browser = {
            always_show_tab_bar = false;
            view_mode = "list";
            show_hidden = true;
            show_permanent_deletion = true;
            show_preview = false;
          };
        };
      };

      # Script: Open in VS Code
      xdg.dataFile."luciole/scripts/Open in VS Code" = {
        executable = true;
        text = ''
          #!${pkgs.runtimeShell}
          if [ "$#" -gt 0 ]; then
              exec ${lib.getExe config.programs.vscode.package} "$@"
          else
              exec ${lib.getExe config.programs.vscode.package} "$PWD"
          fi
        '';
      };

      # Make Luciole the default file chooser
      xdg.portal = {
        enable = true;

        extraPortals = [
          config.programs.luciole.package
        ];

        config.common = {
          "org.freedesktop.impl.portal.FileChooser" = [
            "luciole"
          ];
        };
      };
    };
}
