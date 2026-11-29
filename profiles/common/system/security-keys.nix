{ pkgs, ... }:
{
  services.pcscd.enable = true;

  services.udev.packages = with pkgs; [
    libfido2
    yubikey-personalization
  ];
}
