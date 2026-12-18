{
  lib,
  config,
  my-lib,
  pkgs,
  ...
}: let
  inherit (my-lib.hyprland) mkBindMap;
  cfg = config.settings.hyprland.swayosd;
in {
  options.settings.hyprland.swayosd.enable = lib.mkOption {
    type = lib.types.bool;
    default = config.settings.hyprland.enable;
  };

  config.settings = let
    # Speaker mute
    unmute = "wpctl set-mute @DEFAULT_AUDIO_SINK@ 0";
    toggle_mute = "swayosd-client --output-volume mute-toggle";

    # Speaker volume
    raise_volume = "swayosd-client --output-volume raise";
    lower_volume = "swayosd-client --output-volume lower";

    # Microphone mute
    toggle_mic = "swayosd-client --input-volume mute-toggle";

    # Thinkpad microphone LED workaround
    get_mic_status = "wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -c MUTED";
    update_mic_led = "brightnessctl -d platform::micmute set $(${get_mic_status})";

    keybinds = {
      XF86AudioRaiseVolume = {
        command = "${unmute} && ${raise_volume}";
        repeating = true;
      };
      XF86AudioLowerVolume = {
        command = "${unmute} && ${lower_volume}";
        repeating = true;
      };
      XF86AudioMute = {command = toggle_mute;};
      XF86AudioMicMute = {command = "${toggle_mic} && ${update_mic_led}";};

      # Monitor brightness
      XF86MonBrightnessDown = {
        command = "swayosd-client --brightness lower";
        repeating = true;
      };
      XF86MonBrightnessUp = {
        command = "swayosd-client --brightness raise";
        repeating = true;
      };

      # Night light (blue light filter)
      XF86Favorites = {
        command = "kill $(pidof hyprsunset) || hyprsunset -t 2000 &";
      };
      F12 = keybinds.XF86Favorites;
    };
  in
    lib.mkIf cfg.enable {
      home-manager = {
        services.swayosd.enable = true;
        home.packages = [
          pkgs.brightnessctl
          pkgs.hyprsunset
        ];
      };

      hyprland.settings = {
        bind = mkBindMap keybinds (key: {
          command,
          repeating ? false,
        }: [
          {
            keys = key;
            dispatcher = "exec_cmd";
            args = command;
            flags = {
              inherit repeating;
              locked = true;
            };
          }
        ]);
      };
    };
}
