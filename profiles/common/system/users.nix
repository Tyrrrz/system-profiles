{ config, ... }:
{
  users.users.${config.profile.primaryUserName} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  home-manager.users.${config.profile.primaryUserName} = {
    # Create standard user directories (e.g., Documents, Downloads, Music, Pictures, Videos)
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
    };
  };
}
