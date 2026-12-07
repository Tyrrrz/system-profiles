{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    # Replacement for history search
    programs.atuin = {
      enable = true;

      enableBashIntegration = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      enableZshIntegration = true;

      flags = [
        # Only use with Ctrl+R
        "--disable-up-arrow"
      ];
    };
  };
}
