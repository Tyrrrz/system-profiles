{ pkgs, ... }:
{
  # Disable the GNOME keyring SSH agent which is enabled automatically
  # when the keyring itself is enabled. GNOME's agent does not support
  # hardware key-bound SSH keys.
  services.gnome.gcr-ssh-agent.enable = false;

  programs.ssh = {
    startAgent = true;

    # Enable ask password flow for non-terminal SSH prompts
    enableAskPassword = true;
    askPassword = "${pkgs.openssh-askpass}/libexec/gtk-ssh-askpass";
  };

  # Load resident key handles (created via `ssh-keygen -K`) into the agent.
  systemd.user.services.ssh-add-resident-keys = {
    description = "Load resident FIDO2 SSH key handles into ssh-agent";
    wantedBy = [ "default.target" ];
    after = [ "ssh-agent.service" ];
    requires = [ "ssh-agent.service" ];
    environment.SSH_AUTH_SOCK = "%t/ssh-agent";
    path = [ pkgs.openssh ];
    serviceConfig.Type = "oneshot";
    script = ''
      shopt -s nullglob
      for key in "$HOME"/.ssh/id_*_sk_rk*; do
        [[ $key == *.pub ]] || ssh-add "$key"
      done
    '';
  };
}
