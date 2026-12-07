{
  # Power and battery management
  services.upower.enable = true;

  # Power profiles
  services.tlp = {
    enable = true;

    # Provide interface compatible with the power-profile-daemon interface
    pd.enable = true;

    # TODO: settings format has changed in recent TLP versions; verify compatibility when upgrading
    settings = {
      # Don't switch power profiles automatically
      TLP_AUTO_SWITCH = 0;

      # Start in balanced mode on boot
      TLP_PROFILE_DEFAULT = "BAL";

      # Performance mode: unlocked
      PLATFORM_PROFILE_ON_AC = "performance";
      CPU_ENERGY_PERF_POLICY_ON_AC = "performance";
      CPU_DRIVER_OPMODE_ON_AC = "active";
      CPU_MIN_PERF_ON_AC = 0;
      CPU_MAX_PERF_ON_AC = 100;
      CPU_BOOST_ON_AC = 1;
      CPU_HWP_DYN_BOOST_ON_AC = 1;

      # Balanced mode: mild throttling
      PLATFORM_PROFILE_ON_BAT = "balanced";
      CPU_ENERGY_PERF_POLICY_ON_BAT = "balance_power";
      CPU_MIN_PERF_ON_BAT = 0;
      CPU_MAX_PERF_ON_BAT = 70;
      CPU_BOOST_ON_BAT = 1;
      CPU_HWP_DYN_BOOST_ON_BAT = 1;

      # Power saving mode: maximum throttling
      PLATFORM_PROFILE_ON_SAV = "low-power";
      CPU_ENERGY_PERF_POLICY_ON_SAV = "power";
      CPU_MIN_PERF_ON_SAV = 0;
      CPU_MAX_PERF_ON_SAV = 30;
      CPU_BOOST_ON_SAV = 0;
      CPU_HWP_DYN_BOOST_ON_SAV = 0;
    };
  };

  # Disable native handling of the power key to allow it to be managed by other software
  services.logind.settings.Login.HandlePowerKey = "ignore";
}
