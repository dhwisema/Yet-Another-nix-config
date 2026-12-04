{
  config,
  lib,
  pkgs,
  ...
}:
{
  imports = [
    ./Niri/niri-base.nix
    ./Niri/stylix.nix
  ];
}
