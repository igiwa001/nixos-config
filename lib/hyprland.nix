{lib, ...}: let
  inherit (lib.generators) mkLuaInline toLua;
  mkLuaValue = toLua {};

  # Utility function to create a hyprland binding
  mkBind = {
    keys,
    dispatcher,
    args ? [],
    flags ? {},
  }: {
    _args = [
      keys
      (mkLuaInline "hl.dsp.${dispatcher}(${
        builtins.concatStringsSep ", "
        (builtins.map mkLuaValue
          (lib.toList args))
      })")
      flags
    ];
  };

  # Creates a list of hyprland bindings bindings
  mkBinds = builtins.map mkBind;

  # Creates a list of hyprland bindings from a keymap. Useful for repetitive bindings.
  mkBindMap = keymap: func:
    mkBinds (builtins.concatLists
      (builtins.map lib.toList
        (builtins.attrValues
          (builtins.mapAttrs func keymap))));
in {
  inherit mkBind mkBinds mkBindMap;
}
