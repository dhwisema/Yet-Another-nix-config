{
  config,
  lib,
  inputs,
  pkgs,
  ...
}:
{
  imports = [ inputs.stylix.nixosModules.stylix ];
  stylix.enableReleaseChecks = false;
  stylix.enable = true;
  stylix.base16Scheme = "${pkgs.base16-schemes}/share/themes/everforest-dark-hard.yaml";
  stylix.polarity = "dark";
  stylix.autoEnable = true;
  stylix.targets.qt.platform = lib.mkForce "qtct";
  stylix.cursor = {
    name = "everforest-cursors";
    package = pkgs.everforest-cursors;
    size = 24;
  };

}
