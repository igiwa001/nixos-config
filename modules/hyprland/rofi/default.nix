{
  lib,
  config,
  my-lib,
  pkgs,
  ...
}: let
  inherit (my-lib.hyprland) mkBinds;
  cfg = config.settings.hyprland.rofi;
in {
  options.settings.hyprland.rofi.enable = lib.mkOption {
    type = lib.types.bool;
    default = config.settings.hyprland.enable;
  };

  config.settings = lib.mkIf cfg.enable {
    home-manager.programs.rofi = {
      enable = true;
      theme = ./theme.rasi;
    };
    hyprland.settings.bind = mkBinds [
      {
        keys = "SUPER_L";
        dispatcher = "exec_cmd";
        args = "kill $(pidof rofi) || rofi -show drun";
        flags.release = true;
      }
    ];
    fonts.packages = [pkgs.nerd-fonts.fira-mono];
  };
}
