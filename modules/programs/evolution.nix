{ config, pkgs, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    home.packages = with pkgs; [
      evolution
    ];

    dconf.settings = {
      "org/gnome/evolution/mail" = {
        layout = 0;
      };
    };
  };
}
