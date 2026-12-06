{
  lib,
  config,
  my-lib,
  pkgs,
  ...
}: let
  inherit (my-lib.hyprland) mkBinds;
  inherit (config.settings) defaults;
  cfg = config.settings.hyprland.clipse;
in {
  options.settings.hyprland.clipse.enable = lib.mkOption {
    type = lib.types.bool;
    default = config.settings.hyprland.enable;
  };

  config = lib.mkIf cfg.enable {
    settings = {
      home-manager.services.clipse = {
        enable = true;
        settings.keyBindings = {
          up = "k,up";
          down = "j,down";
          nextPage = "l,right";
          prevPage = "h,left";
          end = "G,end";
          home = "g,home";
          quit = "q,esc";
          remove = "x,delete,backspace";
          selectDown = "shift+j,shift+down";
          selectUp = "shift+k,shift+up";
        };
      };

      hyprland.settings.bind = mkBinds [
        {
          keys = "SUPER + V";
          dispatcher = "exec_cmd";
          args = [
            "kill $(pidof clipse) || ${defaults.terminal} --class clipse -e clipse"
            {
              float = true;
              size = [622 652];
              stay_focused = true;
            }
          ];
        }
      ];
    };
    environment.systemPackages = [pkgs.wl-clipboard];
  };
}
