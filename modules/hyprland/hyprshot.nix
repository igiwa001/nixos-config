{
  lib,
  config,
  my-lib,
  pkgs,
  ...
}: let
  inherit (my-lib.hyprland) mkBindMap;
  cfg = config.settings.hyprland.hyprshot;

  modes = {
    Print = "region";
    "SHIFT + Print" = "window";
    "CTRL + Print" = "output";
  };
in {
  options.settings.hyprland.hyprshot.enable = lib.mkOption {
    type = lib.types.bool;
    default = config.settings.hyprland.enable;
  };

  config.settings = lib.mkIf cfg.enable {
    home-manager.home = {
      packages = [pkgs.hyprshot];
      sessionVariables.HYPRSHOT_DIR = "${config.settings.user.homeDirectory}/Pictures";
    };
    hyprland.settings.bind = mkBindMap modes (keys: mode: [
      {
        inherit keys;
        dispatcher = "exec_cmd";
        args = "hyprshot -z -m ${mode}";
      }
    ]);
  };
}
