{
  # Power profiles
  services.power-profiles-daemon.enable = true;

  # Battery management
  services.upower.enable = true;

  # Don't power off on the power key
  services.logind.settings.Login.HandlePowerKey = "ignore";
}
