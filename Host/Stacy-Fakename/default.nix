{
  pkgs,
  lib,
  ...
}:
{
  #uhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
  #tailscale peer relay
  networking.firewall.allowedUDPPorts = [ 40000 ];
}
