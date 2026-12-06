{ pkgs, ... }:
{
  programs.ssh = {
    # Enable the askpass mechanism for non-terminal SSH prompts
    enableAskPassword = true;
    askPassword = "${pkgs.openssh-askpass}/libexec/gtk-ssh-askpass";

    # SSH agent is used to expose SSH identities to clients without exposing the actual SSH keys,
    # which is useful for scenarios like DevContainers.
    # We're using GNOME keyring, which provides its own SSH agent, so disable the built-in one.
    startAgent = false;
  };
}
