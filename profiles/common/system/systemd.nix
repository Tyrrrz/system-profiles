{
  systemd = {
    # Don't store coredumps on disk, as they can be very large
    # and are not needed for day-to-day operation.
    coredump.settings.Coredump = {
      Storage = "none";
      ProcessSizeMax = 0;
    };
  };
}
