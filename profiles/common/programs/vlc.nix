{ config, pkgs, ... }:
{
  home-manager.users.${config.profile.primaryUserName} = {
    home.packages = [
      pkgs.vlc
    ];

    # Make VLC the default media player
    xdg.mimeApps = {
      enable = true;

      defaultApplicationPackages = [
        pkgs.vlc
      ];
    };
  };
}
