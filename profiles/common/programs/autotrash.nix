{
  config,
  lib,
  pkgs,
  ...
}:
{
  home-manager.users.${config.profile.primaryUserName} = {
    home.packages = with pkgs; [
      autotrash
    ];

    # Permanently delete trashed files older than 30 days
    systemd.user = {
      services.autotrash = {
        Unit = {
          Description = "Purge old trashed files";
        };

        Service = {
          Type = "oneshot";
          ExecStart = "${lib.getExe pkgs.autotrash} -td 30";
        };
      };

      timers.autotrash = {
        Unit = {
          Description = "Purge old trashed files";
        };

        Timer = {
          OnCalendar = "daily";
          Persistent = true;
        };

        Install = {
          WantedBy = [ "timers.target" ];
        };
      };
    };
  };
}
