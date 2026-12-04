{
  lib,
  config,
  pkgs,
  username,
  ...
}:
{
  networking = {
    networkmanager.enable = true;

    #useNetworkd = true;
    #    useDHCP = true;
    #wireless.iwd = {
    #  enable = true;
    #};
  };
  users.users.${username}.extraGroups = [ "networkmanager" ];
  environment.systemPackages = with pkgs; [ ];
  boot.kernelModules = [ "pkcs8_key_parser" ];
}
