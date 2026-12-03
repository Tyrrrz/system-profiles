{ config, pkgs, ... }:
{
  home-manager.users.${config.profile.primaryUserName} = {
    home.packages = with pkgs; [
      evolution
    ];

    dconf.settings = {
      "org/gnome/evolution/mail" = {
        layout = 0;
      };
    };

    # Make Evolution the default mail client
    xdg.mimeApps = {
      enable = true;

      defaultApplicationPackages = [
        pkgs.evolution
      ];
    };
  };
}
