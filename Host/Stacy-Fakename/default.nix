{
  pkgs,
  lib,
  ...
}:
{
  imports = [
    ../../Modules/Containers/immich-public.nix
    ../../Modules/Containers/caddy.nix
  ];
  #uhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhhh
  #tailscale peer relay
  networking.firewall.allowedUDPPorts = [ 40000 ];
}
