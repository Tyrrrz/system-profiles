{ config, ... }:
{
  virtualisation = {
    containers.enable = true;
    spiceUSBRedirection.enable = true;

    docker = {
      enable = true;

      # Run the docker daemon only when needed, rather than on boot
      enableOnBoot = false;

      # Delete unused resources periodically
      autoPrune.enable = true;
    };
  };

  users.users.${config.profile.primaryUserName}.extraGroups = [
    "docker"
  ];
}
