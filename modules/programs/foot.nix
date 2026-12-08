{
  config,
  lib,
  pkgs,
  ...
}:
{
  home-manager.users.${config.host.primaryUser} = {
    programs.foot = {
      enable = true;

      settings = {
        main = {
          font = "monospace:size=12";
          pad = "12x12 center";
        };

        cursor = {
          style = "beam";
        };

        bell = {
          urgent = "yes";
          notify = "yes";
          command = "${lib.getExe' pkgs.pulseaudio "paplay"} ${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/bell.oga";
          command-focused = "yes";
        };
      };
    };

    # Make Foot the default terminal
    xdg.terminal-exec = {
      enable = true;

      settings.default = [
        "foot.desktop"
      ];
    };
  };
}
