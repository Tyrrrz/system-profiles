{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    programs.bash = {
      enable = true;

      # Enable the bell sound (only in interactive shells)
      bashrcExtra = ''
        if [[ $- == *i* ]]; then
          bind 'set bell-style audible'
        fi
      '';
    };
  };
}
