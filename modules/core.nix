{ pkgs, ... }:

{
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  boot.supportedFilesystems = [ "ntfs" ];
  boot.loader.systemd-boot.configurationLimit = 5;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;
  security.rtkit.enable = true;

  networking.hostName = "kombi";

  time.timeZone = "America/New_York";

  users.users.kombi = {
    extraGroups = [ "wheel" "networkmanager" ];
    isNormalUser = true;
  };
  system.stateVersion = "26.11";
}
