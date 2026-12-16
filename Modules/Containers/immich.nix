{ config, ... }: {
  services.immich = {
    enable = true;
    user = "immich";
    group = "immich";
    mediaLocation = "/data/immich";
    machine-learning.enable = true;
    host = "localhost";
  };
}
