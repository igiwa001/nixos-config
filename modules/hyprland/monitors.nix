{
  lib,
  config,
  ...
}: let
  cfg = config.settings.hyprland;
in
  lib.mkIf cfg.enable {
    settings.hyprland.settings.monitor = [
      {
        output = "desc:LG Electronics LG ULTRAGEAR 404NTGYA6311";
        position = "0x0";
        scale = 1.33;
        bitdepth = 10;
      }
      {
        output = "desc:AOC 24P2W1DG5 PSMM1HA001150";
        mode = "highres";
        position = "1920x-400";
        scale = 1.2;
        transform = 3;
      }
      {
        output = "desc:AOC 2470W GGJL1HA182550";
        mode = "highres";
        position = "auto-up";
      }
      {
        output = "desc:AOC Q27V5C 18DQ1HA025220";
        position = "auto-up";
        scale = 1.25;
      }
      {
        output = "desc:Samsung Electric Company C27R50x H4CRB03181L";
        position = "auto-up";
      }
      {
        output = "desc:Samsung Electric Company SAMSUNG H1AK500000";
        position = "auto-up";
        scale = 2;
      }
      {
        output = "desc:Hisense Electric Co. Ltd. HISENSE 0x00000001";
        mode = "highres";
        mirror = "desc:LG Electronics LG ULTRAGEAR 404NTGYA6311";
        bitdepth = 10;
      }
    ];
  }
