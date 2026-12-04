{
  lib,
  wrapperpkgs,
  catppuccin,
}:
lib.composeManyExtensions (
  [
    wrapperpkgs.overlays.default
    (import ./wrappers { inherit catppuccin; })
  ]
  ++ map (item: import item) [
    ./fish-plugins.nix
    ./grub.nix
    ./iio-niri
  ]
)
