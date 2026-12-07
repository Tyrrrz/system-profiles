{ config, pkgs, ... }:
{
  imports = [
    ./hardware-configuration.nix
    ../../modules
  ];

  # Lenovo 14IPH11 (83QK*)
  host = {
    name = "nomad";
    primaryUser = "tyrrrz";
  };

  system.stateVersion = "26.05";

  home-manager.users.${config.host.primaryUser} = {
    # Situational packages
    home.packages = with pkgs; [
      android-tools
    ];

    # 2.8K on a 14" display is too tiny, scale it up
    programs.umbriel.settings.output."eDP-1".scale = 1.2;
  };
}
