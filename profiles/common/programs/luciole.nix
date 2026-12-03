{
  config,
  lib,
  pkgs,
  ...
}:
{
  home-manager.users.${config.profile.primaryUserName} =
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

      # Define custom sidebar bookmarks for all file managers and pickers
      gtk = {
        enable = true;

        gtk3 = {
          bookmarks = [
            "file:///etc/nixos NixOS Config"
          ]
          # Preserve default XDG bookmarks
          ++ lib.pipe config.xdg.userDirs [
            (dirs: dirs // config.xdg.userDirs.extraConfig)
            # Filter out attributes that throw (e.g., deprecated ones)
            # and non-string value (e.g., functions)
            (lib.filterAttrs (
              _: dir:
              let
                result = builtins.tryEval dir;
              in
              result.success && lib.isString result.value
            ))
            (lib.mapAttrsToList (_: dir: "file://${dir} ${builtins.baseNameOf dir}"))
            lib.unique
          ];
        };
      };

      # Make Luciole the default file manager
      xdg.mimeApps = {
        enable = true;

        defaultApplicationPackages = [
          config.programs.luciole.package
        ];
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
