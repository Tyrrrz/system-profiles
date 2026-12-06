{
  config,
  lib,
  pkgs,
  ...
}:
{
  virtualisation = {
    containers.enable = true;

    docker = {
      enable = true;

      # Don't start docker daemon on boot.
      # It will still start automatically when needed.
      enableOnBoot = false;

      autoPrune.enable = true;
    };

    libvirtd = {
      enable = true;

      # Don't restart previously running guests on boot
      onBoot = "ignore";

      qemu = {
        package = pkgs.qemu;
        swtpm.enable = true;
      };
    };

    spiceUSBRedirection.enable = true;
  };

  # Don't start libvirt daemon on boot.
  # It will still start automatically when needed.
  systemd.services.libvirtd.wantedBy = lib.mkForce [ ];

  # Ensure that libvirt's default network starts with libvirt
  systemd.services.libvirt-default-network = {
    description = "Ensure libvirt default network is active and autostarted";
    wantedBy = [ "libvirtd.service" ];
    partOf = [ "libvirtd.service" ];
    after = [ "libvirtd.service" ];
    requires = [ "libvirtd.service" ];
    path = [ config.virtualisation.libvirtd.package ];
    serviceConfig = {
      Type = "oneshot";
      RemainAfterExit = true;
    };
    script = ''
      virsh net-autostart default || true
      virsh net-info default | grep -q 'Active:.*yes' || virsh net-start default
    '';
  };

  users.users.${config.profile.primaryUserName}.extraGroups = [
    "docker"
    "libvirtd"
    "kvm"
  ];
}
