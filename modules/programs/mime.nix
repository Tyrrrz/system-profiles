{ config, pkgs, ... }:
{
  home-manager.users.${config.host.primaryUser} =
    { config, ... }:
    {
      xdg.mimeApps = {
        enable = true;

        # Earlier packages take priority for the same associations
        defaultApplicationPackages = [
          pkgs.qview
          pkgs.vlc
          config.programs.micro.package
          pkgs.evolution
          config.programs.google-chrome.finalPackage
          config.programs.luciole.package
          config.programs.vscode.package
          pkgs.transmission_4-gtk
        ];
      };
    };
}
