{ config, ... }:
{
  home-manager = {
    useGlobalPkgs = true;
    useUserPackages = true;

    backupFileExtension = "backup";
    overwriteBackup = true;

    users.${config.host.primaryUser} = {
      home = {
        stateVersion = config.system.stateVersion;
      };
    };
  };
}
