{ pkgs, config, ... }:

{
  imports = [
    ./apps.nix
    ./theme.nix
  ];
  programs.foot.enable = true;
  programs.fuzzel.enable = true;
  programs.waybar.enable = true;
  services.mako.enable = true;
  services.polkit-gnome.enable = true;
  programs.hyprlock.enable = true;
  services.swayidle.enable = true;

  home.packages = with pkgs; [
    xwayland-satellite
    swaybg
    pavucontrol
  ];

  xdg.desktopEntries.nemo = {
      name = "Nemo";
      exec = "${pkgs.nemo-with-extensions}/bin/nemo";
  };
  xdg.mimeApps = {
      enable = true;
      defaultApplications = {
          "inode/directory" = [ "nemo.desktop" ];
          "application/x-gnome-saved-search" = [ "nemo.desktop" ];
      };
  };

  xdg.configFile."niri/config.kdl".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/knicks/config/niri/config.kdl";

  xdg.configFile."foot/foot.ini".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/knicks/config/foot/foot.ini";

  xdg.configFile."fuzzel/fuzzel.ini".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/knicks/config/fuzzel/fuzzel.ini";

  xdg.configFile."waybar".source =
    config.lib.file.mkOutOfStoreSymlink
      "${config.home.homeDirectory}/knicks/config/waybar";

}
