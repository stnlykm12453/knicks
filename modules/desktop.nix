{ ... }:
{
  imports = [
    ./common.nix
  ];

  hardware.graphics.enable = true;
  hardware.nvidia.open = false;
}
