{
  config,
  lib,
  pkgs,
  ...
}:
{
  services.gnome.gnome-keyring.enable = true;

  # GNOME keyring's SSH agent does not inherit OpenSSH agent's environment,
  # most notably the askpass configuration. This happens because the keyring
  # initializes before the user session. Fix that with a routing script.
  systemd.user.services.gcr-ssh-agent.environment = {
    SSH_ASKPASS_REQUIRE = "force";
    SSH_ASKPASS = pkgs.writeShellScript "gcr-ssh-askpass-wrapper" ''
      set -e
      environment="$(${pkgs.systemd}/bin/systemctl --user show-environment)"
      while IFS= read -r variable; do
        case "$variable" in
          DISPLAY=*|WAYLAND_DISPLAY=*|XAUTHORITY=*)
            export "$variable"
            ;;
        esac
      done <<< "$environment"
      exec ${config.programs.ssh.askPassword} "$@"
    '';
  };

  # Disable the built-in OpenSSH agent since the GNOME keyring provides its own
  programs.ssh.startAgent = lib.mkForce false;
}
