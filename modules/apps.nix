{pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    nil
    nixd
    fastfetch
    btop
    pciutils
    gparted
    brightnessctl
  ];
}
