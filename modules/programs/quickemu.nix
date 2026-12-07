{ config, pkgs, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    home.packages = with pkgs; [
      quickemu
      quickgui
    ];
  };
}
