{ ... }:
{
  imports = [ ./hardware-configuration.nix ];

  # Exercise the machine-specific AMD GPU module loading path in CI.
  boot.kernelModules = [ "amdgpu" ];

  system.stateVersion = "25.05";
}
