{
  config,
  pkgs,
  ...
}:
{
  home-manager.users.${config.host.primaryUser} = {
    programs.ghostty = {
      enable = true;

      settings = {
        font-family = "monospace";
        font-size = 12;

        window-padding-x = 12;
        window-padding-y = 12;
        window-padding-balance = true;

        cursor-style = "bar";
        cursor-style-blink = false;

        bell-features = "audio,attention,title";
        bell-audio-path = "${pkgs.sound-theme-freedesktop}/share/sounds/freedesktop/stereo/bell.oga";

        keybind = [
          # Ctrl+C copies only if there's a selection, otherwise it interrupts as usual
          "performable:ctrl+c=copy_to_clipboard"
          "ctrl+v=paste_from_clipboard"
        ];
      };
    };

    # Make Ghostty the default terminal
    xdg.terminal-exec = {
      enable = true;

      settings.default = [
        "com.mitchellh.ghostty.desktop"
      ];
    };
  };
}
