{ pkgs, ... }:
{
  services.pcscd.enable = true;

  services.udev.packages = with pkgs; [
    libfido2
    yubikey-personalization
  ];

  # Allow the security key as a replacement for various password prompts.
  # To register the key, run:
  # pamu2fcfg -N | sudo tee -a /etc/u2f-mappings
  # To register additional keys, run:
  # pamu2fcfg -n -N | sudo tee -a /etc/u2f-mappings
  security.pam.u2f = {
    enable = true;

    settings = {
      authfile = "/etc/u2f-mappings";
      cue = true;
      pinverification = 1;
    };
  };
}
