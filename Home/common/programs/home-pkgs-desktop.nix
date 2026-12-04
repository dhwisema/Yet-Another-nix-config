{
  pkgs,
  inputs,
  lib,
  ...
}:
{
  imports = [
    ./glide.nix
    ./ghostty.nix
    ./helix.nix
    ./zellij.nix
    ./halloy.nix
    ./signal.nix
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
  ];
  # xdg.configFile."nixpkgs/config.nix".text = "{ allowUnfree = true; }";
}
