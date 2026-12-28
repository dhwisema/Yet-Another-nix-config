{
  pkgs,
  inputs,
  lib,
  ...
}:
{
  imports = [
    ./glide.nix
    ./kitty.nix
    ./helix.nix
    ./zellij.nix
    ./halloy.nix
  ];
  home.packages = with pkgs; [
    onlyoffice-desktopeditors
    smplayer
    foliate
    nixfmt
    nixfmt-tree
    kicad
    nil
    element-desktop
    nixd
    webcord-vencord
    age
    sops
    halloy
    signal-desktop
    owmods-gui
  ];
  # xdg.configFile."nixpkgs/config.nix".text = "{ allowUnfree = true; }";
}
