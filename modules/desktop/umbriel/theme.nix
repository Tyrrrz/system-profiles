{ config, ... }:
{
  home-manager.users.${config.host.primaryUser} =
    { config, ... }:
    {
      programs.umbriel.settings = {
        input = {
          cursor = {
            theme = config.home.pointerCursor.name;
            size = config.home.pointerCursor.size;
          };
        };
      };
    };
}
