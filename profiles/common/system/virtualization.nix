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

      # Run the docker daemon only when needed, rather than on boot
      enableOnBoot = false;

      autoPrune.enable = true;
    };

    libvirtd = {
      enable = true;

      # Don't restart previously running guests on boot
      onBoot = "ignore";

      # Enable emulated TPM for QEMU guests
      qemu.swtpm.enable = true;
    };

    spiceUSBRedirection.enable = true;
  };

  # Run the libvirt daemon only when needed, rather than on boot
  systemd.services.libvirtd.wantedBy = lib.mkForce [ ];

  # Ensure that libvirt's default network starts with libvirt
  systemd.services.libvirt-default-network = {
    description = "Ensure libvirt default network starts automatically";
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
      virsh net-autostart default
      virsh net-info default | grep -q 'Active:.*yes' || virsh net-start default
    '';
  };

  users.users.${config.profile.primaryUserName}.extraGroups = [
    "docker"
    "libvirtd"
    "kvm"
  ];
}
