{ ... }:
{
  # Use GNOME Keyring for managing secrets
  services.gnome.gnome-keyring.enable = true;

  # Unlock the keyring automatically when logging in through the greeter
  security.pam.services.greetd = {
    enableGnomeKeyring = true;

    # Disable U2F since we need a password to unlock the keyring
    u2f.enable = false;
  };

  # Disable the GNOME keyring SSH agent which is enabled automatically
  # when the keyring itself is enabled. GNOME's agent does not support
  # some authentication methods, such as FIDO2.
  # The downside is that SSH key passphrases are not cached, which means
  # you will need to enter them manually each time they are used.
  # However, if using FIDO2 keys for SSH authentication, this is irrelevant.
  services.gnome.gcr-ssh-agent.enable = false;
}
