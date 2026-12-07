{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    # Replacement for `cd`
    programs.zoxide = {
      enable = true;

      enableBashIntegration = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      enableZshIntegration = true;

      options = [
        "--cmd cd"
      ];
    };
  };
}
