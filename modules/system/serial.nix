{ config, ... }:
{
  users.users.${config.host.primaryUser}.extraGroups = [ "dialout" ];
}
