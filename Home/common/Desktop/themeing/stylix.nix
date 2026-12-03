{
  inputs,
  lib,
  pkgs,
  stylix,
  ...
}:
{
  stylix.enableReleaseChecks = false;
  #stylix.targets.profileName = [ "profile_0" ];
  stylix.targets.helix.enable = true;
  stylix.targets.ghostty.enable = true;
  stylix.targets.rofi.enable = true;
}
