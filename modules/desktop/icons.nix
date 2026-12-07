{ config, pkgs, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    gtk = {
      enable = true;

      iconTheme = {
        name = "Numix-Circle";
        package = pkgs.numix-icon-theme-circle;
      };
    };
  };
}
