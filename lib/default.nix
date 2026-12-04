{lib, ...} @ params: {
  types = import ./types.nix params;
  hyprland = import ./hyprland.nix params;

  forAllSystems = lib.genAttrs lib.systems.flakeExposed;
}
