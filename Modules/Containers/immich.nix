{ config, ... }: {
  services.immich = {
    enable = true;
    user = "immich";
    group = "immich";
    mediaLocation = "/data/immich";
    machine-learning.enable = true;
    #change to false and "localhost" after setup
    host = "localhost";
    openFirewall = true;

  };
}
