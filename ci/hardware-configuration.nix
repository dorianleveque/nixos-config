{ modulesPath, ... }:
{
  # Exercise the hardware-triggered AMD GPU module loading in CI.
  boot.kernelModules = [ "amdgpu" ];

  boot.loader.grub.device = "/dev/sda";
  fileSystems."/" = {
    device = "/dev/sda1";
    fsType = "ext4";
  };
}
