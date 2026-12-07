{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    programs.bash = {
      enable = true;

      # Enable the bell sound
      bashrcExtra = ''
        bind 'set bell-style audible'
      '';
    };
  };
}
