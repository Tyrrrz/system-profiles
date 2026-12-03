{ config, pkgs, ... }:
{
  virtualisation = {
    containers.enable = true;

    docker = {
      enable = true;
      autoPrune.enable = true;
    };

    libvirtd = {
      enable = true;
      qemu = {
        package = pkgs.qemu;
        swtpm.enable = true;
      };
    };

    spiceUSBRedirection.enable = true;
  };

  # Ensure the libvirt default network is active and autostarted
  systemd.services.libvirt-default-network = {
    description = "Ensure libvirt default network is active and autostarted";
    wantedBy = [ "multi-user.target" ];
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

  users.users.${config.profile.primaryUserName} = {
    extraGroups = [
      "docker"
      "libvirtd"
      "kvm"
    ];
  };
}
