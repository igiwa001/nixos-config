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

  # TODO: Make clipse use vim keys again. Also remove window rule in favor of exec_cmd arg.
  config = lib.mkIf cfg.enable {
    settings = {
      hyprland.settings = {
        exec_cmd = ["clipse --listen"];
        window_rule = [
          {
            match.class = "clipse";
            float = true;
            size = [622 652];
          }
        ];
        bind = mkBinds [
          {
            keys = "SUPER + V";
            dispatcher = "exec_cmd";
            args = "kill $(pidof clipse) || ${defaults.terminal} --class clipse -e clipse";
          }
        ];
      };
      home-manager.home.packages = [pkgs.clipse];
    };
    environment.systemPackages = [pkgs.wl-clipboard];
  };
}
