{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.ghostty = {
    enable = true;
    enableFishIntegration = true;
    systemd.enable = true;
    settings = {
      theme = "stylix";
      shell-integration-features = true;
      # window-decoration = "client";
      font-family = "FiraCode Nerd Font";
    };
  };
}
