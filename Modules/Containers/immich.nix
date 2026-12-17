{ config, ... }: {
  services.immich = {
    enable = true;
    user = "immich";
    group = "immich";
    mediaLocation = "/data/immich";
    machine-learning.enable = true;
    #change to false and "localhost" after setup
    host = "127.0.0.1";
    openFirewall = true;

  };
}
