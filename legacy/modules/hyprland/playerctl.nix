{
  lib,
  config,
  my-lib,
  pkgs,
  ...
}: let
  inherit (my-lib.hyprland) mkBindMap;
  cfg = config.settings.hyprland.playerctl;
  playerctl-bin = "${pkgs.playerctl}/bin/playerctl";

  keybinds = {
    XF86AudioPlay = "${playerctl-bin} play-pause";
    XF86AudioPause = "${playerctl-bin} pause";
    XF86AudioStop = "${playerctl-bin} stop";
    XF86AudioNext = "${playerctl-bin} next";
    XF86AudioPrev = "${playerctl-bin} previous";
  };
in {
  options.settings.hyprland.playerctl.enable = lib.mkOption {
    type = lib.types.bool;
    default = config.settings.hyprland.enable;
  };

  config.settings.hyprland.settings.bind =
    lib.mkIf cfg.enable
    (mkBindMap keybinds (keys: args: [
      {
        inherit keys args;
        dispatcher = "exec_cmd";
      }
    ]));
}
