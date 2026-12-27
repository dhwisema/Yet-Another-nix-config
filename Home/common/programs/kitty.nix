{
  config,
  lib,
  pkgs,
  ...
}:
{
  programs.kitty = {
    enableGitIntegration = true;
    shellIntegration.enableFishIntegration = true;
    enable = true;
  };
}
