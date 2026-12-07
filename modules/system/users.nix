{ config, ... }:
{
  users.users.${config.host.primaryUser} = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  home-manager.users.${config.host.primaryUser} = {
    # Create standard user directories (e.g., Documents, Downloads, Music, Pictures, Videos)
    xdg.userDirs = {
      enable = true;
      createDirectories = true;
    };
  };
}
