{
  lib,
  config,
  my-lib,
  ...
}: let
  inherit (config.settings) defaults;
  inherit (my-lib.hyprland) mkBind mkBinds mkBindMap;
  cfg = config.settings.hyprland;

  # Direction keymap
  directions = {
    H = "left";
    J = "down";
    K = "up";
    L = "right";
  };

  # Workspace keymap
  workspaces = {
    "1" = "1";
    "2" = "2";
    "3" = "3";
    "4" = "4";
    "5" = "5";
    "6" = "6";
    "7" = "7";
    "8" = "8";
    "9" = "9";
    "0" = "10";
  };
in {
  settings.hyprland.settings = lib.mkIf cfg.enable {
    bind =
      mkBinds [
        {
          keys = "SUPER + mouse:272";
          dispatcher = "window.drag";
          flags.mouse = true;
        }
        {
          keys = "SUPER + mouse:273";
          dispatcher = "window.resize";
          flags.mouse = true;
        }

        {
          keys = "SUPER + Q";
          dispatcher = "window.close";
        }
        {
          keys = "SUPER + F";
          dispatcher = "window.fullscreen";
          args = {
            action = "toggle";
            mode = "maximized";
          };
        }
        {
          keys = "SUPER + SHIFT + F";
          dispatcher = "window.fullscreen";
          args = {
            action = "toggle";
            mode = "fullscreen";
          };
        }
        {
          keys = "SUPER + G";
          dispatcher = "window.float";
          args.action = "toggle";
        }
      ]
      ++ (mkBindMap directions (key: direction: [
        {
          keys = "SUPER + ${key}";
          dispatcher = "focus";
          args = {inherit direction;};
        }
        {
          keys = "SUPER + SHIFT + ${key}";
          dispatcher = "window.swap";
          args = {inherit direction;};
        }
        {
          keys = "ALT + ${key}";
          dispatcher = "window.move";
          args.monitor = direction;
        }
        {
          keys = "ALT + SHIFT + ${key}";
          dispatcher = "workspace.move";
          args.monitor = direction;
        }
      ]))
      ++ (mkBindMap workspaces (key: workspace: [
        {
          keys = "SUPER + ${key}";
          dispatcher = "focus";
          args = {inherit workspace;};
        }
        {
          keys = "SUPER + SHIFT + ${key}";
          dispatcher = "window.move";
          args = {inherit workspace;};
        }
      ]))
      ++ lib.optional (defaults.terminal != null) (mkBind {
        keys = "SUPER + T";
        dispatcher = "exec_cmd";
        args = defaults.terminal;
      })
      ++ lib.optional (defaults.browser != null) (mkBind {
        keys = "SUPER + B";
        dispatcher = "exec_cmd";
        args = defaults.browser;
      });
  };
}
