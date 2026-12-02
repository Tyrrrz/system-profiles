{ config, ... }:
{
  # Use GNOME Keyring for managing secrets
  services.gnome.gnome-keyring.enable = true;

  home-manager.users.${config.profile.primaryUserName} = {
    programs.noctalia = {
      enable = true;

      settings = {
        bluetooth = {
          connect_when_enabled = true;
          connection_notifications = true;
        };

        location = {
          auto_locate = true;
        };

        nightlight = {
          enabled = true;
        };

        shell = {
          clipboard_enabled = false;
          external_ip_enabled = true;
          polkit_agent = true;
          screen_time_enabled = true;
          settings_expand_all_groups = true;
        };
      };
    };
  };
}
