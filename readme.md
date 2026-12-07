# System Profiles

My personal NixOS host configurations.

## Usage

### New host

To get started on a new machine, install NixOS and then follow these steps:

1. Clone or download this repository locally
2. Change into the repository directory
3. Copy the auto-generated system configuration into the repository:
    - `cp /etc/nixos/hardware-configuration.nix hosts/<name>/hardware-configuration.nix`
    - `cp /etc/nixos/configuration.nix hosts/<name>/default.nix`
4. Edit `hosts/<name>/default.nix`:
    - Keep `imports = [ ... ];`
    - Keep `system.stateVersion`
    - Add `host.name = "<name>";`
    - Add `host.primaryUser = "<username>";`
    - Move any stray hardware-related configuration into `hosts/<name>/hardware-configuration.nix`
    - Remove everything else
5. Update `flake.nix` to include the new host under the `outputs` section
6. Rebuild the system:
  
```sh
sudo nixos-rebuild switch --flake .#<name> \
  --option extra-experimental-features "nix-command flakes"
```

### Existing host

To get started on a machine whose configuration is already in this repository (for example, after a hard reset), install NixOS and then follow these steps:

1. Clone or download this repository locally
2. Change into the repository directory
3. Rebuild the system:

```sh
sudo nixos-rebuild switch --flake .#<name> \
  --option extra-experimental-features "nix-command flakes"
```

### Rebuild

After the initial rebuild, subsequent rebuilds can be done with just:

```sh
sudo nixos-rebuild switch --flake .
```
