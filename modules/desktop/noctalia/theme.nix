{ config, pkgs, ... }:
{
  home-manager.users.${config.host.primaryUser} = {
    home.packages = with pkgs; [
      # Sound theme
      sound-theme-freedesktop
    ];

    programs.noctalia.settings = {
      theme = {
        mode = "dark";
        source = "community";
        community_palette = "Tomorrow";

        # Templates automatically re-style supported applications
        # or UI libraries to match Noctalia's current theme.
        templates = {
          enable_builtin_templates = true;
          builtin_ids = [
            "btop"
            "foot"
            "gtk3"
            "gtk4"
            "kcolorscheme"
            "luciole"
            "qt"
            "umbriel"
          ];
        };
      };

      wallpaper = {
        default.path = "${../../assets/wallpaper.jpg}";

        transition = [ "fade" ];
        transition_duration = 200;
      };

      audio = {
        enable_sounds = true;
        sound_theme = "freedesktop";
      };

      shell = {
        screen_corners = {
          enabled = true;
        };
      };
    };

    # Some manual plumbing is required for Noctalia's themes to apply to programs whose settings are managed by Home Manager

    gtk = {
      enable = true;

      gtk3.theme = {
        name = "adw-gtk3-dark";
        package = pkgs.adw-gtk3;
      };

      gtk4.theme = null;
    };

    qt = {
      enable = true;
      platformTheme.name = "qtct";
    };

    programs = {
      foot.settings.main.include = "~/.config/foot/themes/noctalia";
      umbriel.settings.include.optional.files = [ "noctalia.toml" ];
      btop.settings.color_theme = "noctalia";
    };
  };
}
