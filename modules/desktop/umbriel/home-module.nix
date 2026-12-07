{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.programs.umbriel;
  tomlFormat = pkgs.formats.toml { };
in
{
  # Umbriel has no Home Manager module in nixpkgs/Home Manager, so provide the minimal
  # equivalent: merge settings from multiple modules and write them to the config file.
  # TODO: this can probably be removed after upgrading to Home Manager v27.05
  options.programs.umbriel = {
    enable = lib.mkEnableOption "Umbriel, a Wayland compositor built on wlroots";

    settings = lib.mkOption {
      type = tomlFormat.type;
      default = { };
      description = "Configuration written to $XDG_CONFIG_HOME/umbriel/config.toml.";
    };
  };

  config.xdg.configFile."umbriel/config.toml" = lib.mkIf (cfg.enable && cfg.settings != { }) {
    source = tomlFormat.generate "umbriel-config.toml" cfg.settings;
  };
}
