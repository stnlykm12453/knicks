{ config, pkgs, ... }:
let
  greeterScript = pkgs.writeShellScript "niri-greeter" ''
    GTK_THEME=Adwaita:dark ${pkgs.gtkgreet}/bin/gtkgreet -l
    ${config.programs.niri.package}/bin/niri msg action quit --skip-confirmation
  '';
  greeterConfig = pkgs.writeText "niri-greeter.kdl" ''
    hotkey-overlay {
      skip-at-startup
    }

    spawn-at-startup "${greeterScript}"

    environment {
      GTK_USE_PORTAL "0"
    }

    XF86MonBrightnessUp allow-when-locked=true {
        spawn "brightnessctl" "--class=backlight" "set" "+10%";
    }

    XF86MonBrightnessDown allow-when-locked=true {
        spawn "brightnessctl" "--class=backlight" "set" "10%-";
    }
  '';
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
