{ config, ... }:
{
  programs.gamemode = {
    enable = true;
  };

  users.users.${config.host.primaryUser}.extraGroups = [
    "gamemode"
  ];
}
