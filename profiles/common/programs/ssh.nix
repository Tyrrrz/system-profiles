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
}
