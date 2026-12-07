{
  config,
  pkgs,
  modulesPath,
  ...
}:
{
  imports = [
    (modulesPath + "/installer/scan/not-detected.nix")
  ];

  nixpkgs.hostPlatform = "x86_64-linux";

  hardware = {
    cpu.intel = {
      npu.enable = true;
      updateMicrocode = config.hardware.enableRedistributableFirmware;
    };
  };

  boot = {
    initrd = {
      availableKernelModules = [
        "xhci_pci"
        "thunderbolt"
        "nvme"
        "usb_storage"
        "sd_mod"
      ];

      kernelModules = [ ];

      luks.devices = {
        "luks-bb23135a-b535-41b6-96b2-a457885b3c0d".device =
          "/dev/disk/by-uuid/bb23135a-b535-41b6-96b2-a457885b3c0d";
        "luks-c199cdc9-3ddd-4d06-8f7b-f8ec9e88cb4c".device =
          "/dev/disk/by-uuid/c199cdc9-3ddd-4d06-8f7b-f8ec9e88cb4c";
      };
    };

    kernelModules = [ "kvm-intel" ];
    extraModulePackages = [ ];
  };

  fileSystems = {
    "/" = {
      device = "/dev/mapper/luks-bb23135a-b535-41b6-96b2-a457885b3c0d";
      fsType = "ext4";
    };

    "/boot" = {
      device = "/dev/disk/by-uuid/2FEA-EBEE";
      fsType = "vfat";
      options = [
        "fmask=0077"
        "dmask=0077"
      ];
    };
  };

  swapDevices = [
    { device = "/dev/mapper/luks-c199cdc9-3ddd-4d06-8f7b-f8ec9e88cb4c"; }
  ];
}
