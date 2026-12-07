{ lib, ... }:
{
  options = {
    host = {
      name = lib.mkOption {
        type = lib.types.str;
        description = "Host name.";
      };

      primaryUser = lib.mkOption {
        type = lib.types.str;
        description = "Name of the primary user account.";
      };
    };
  };
}
