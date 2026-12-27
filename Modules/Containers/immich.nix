{
  config,
  pkgs,
  lib,
  ...
}:
{
  hardware.graphics = {
    enable = true;
    extraPackages = with pkgs; [
      intel-media-driver
      intel-compute-runtime
    ];
  };

  services.immich = {
    enable = true;
    user = "immich";
    group = "immich";
    mediaLocation = "/data/immich";
    machine-learning.enable = true;
    #todo -> json into nix settings = {};
    host = "127.0.0.1";
    accelerationDevices = [ "/dev/dri/renderD128" ];
  };
  systemd.services.immich-server.serviceConfig = {
    ReadWritePaths = [
      config.services.immich.mediaLocation
      "/var/lib/immich"
    ];
  };

  systemd.services.immich-machine-learning.serviceConfig = {
    ReadWritePaths = [
      "/var/cache/immich"
      "/var/lib/immich"
    ];
  };

}
