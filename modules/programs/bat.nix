{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    # Replacement for `cat`
    programs.bat = {
      enable = true;
    };

    home.shellAliases = {
      cat = "bat";
    };
  };
}
