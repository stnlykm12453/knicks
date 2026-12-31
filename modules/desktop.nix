{ config, pkgs, ... }:

let
  greeterStyle = pkgs.replaceVars ../config/gtkgreet/greeter.css {
    wallpaper = ../config/gtkgreet/bg-blurred.png;
  };

  greeterScript = pkgs.writeShellScript "niri-greeter" ''
    GTK_THEME=Adwaita:dark ${pkgs.gtkgreet}/bin/gtkgreet -l -s ${greeterStyle}
    ${config.programs.niri.package}/bin/niri msg action quit --skip-confirmation
  '';

  greeterConfig = pkgs.replaceVars ../config/gtkgreet/greeter.kdl {
    inherit greeterScript;
    brightnessctl = "${pkgs.brightnessctl}/bin/brightnessctl";
  };
in
{
  imports = [
    ./fonts.nix
    ./apps.nix
  ];

  security.polkit = {
    enable = true;
    enablePkexecWrapper = true;
  };

  services.hardware.bolt.enable = true;
  services.gvfs.enable = true;
  services.udisks2.enable = true;
  programs.niri.enable = true;

  services.greetd = {
    enable = true;
    settings = {
      default_session = {
        command = "${config.programs.niri.package}/bin/niri -c ${greeterConfig}";
        user = "greeter";
      };
    };
  };

  environment.etc."greetd/environments".text = ''
    niri-session
    bash
  '';

  systemd.user.services.niri.enableDefaultPath = false;
}
