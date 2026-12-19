{ pkgs, lib, ... }: {
  services.immich-public-proxy = {
    enable = true;
    immichUrl = "https://immich.cougar-betelgeuse.ts.net";
    settings = {
      PUBLIC_BASE_URL = "pics.irrelevancyisthygoal.com";
      port = 3000;
      DOWNLOAD_ORIGINAL_PHOTO = true;
      DOWNLOAD_RAW_PHOTO = true;
      ALLOW_DOWNLOAD_ALL = 1; # 1 = allow downloading all/albums

      # Show the public homepage instead of redirecting/404ing on "/"
      SHOW_HOME_PAGE = true;

      # Trust reverse proxy headers (X-Forwarded-For / X-Forwarded-Proto) from Caddy
      TRUST_PROXY = true;
    };
  };
  systemd.services.immich-public-proxy = {
    serviceConfig = {
      DynamicUser = true;
      PrivateTmp = true;
      ProtectSystem = "strict";
      ProtectHome = true;
      ProtectKernelTunables = true;
      ProtectKernelModules = true;
      ProtectKernelLogs = true;
      ProtectControlGroups = true;
      ProtectClock = true;
      ProtectHostname = true;
      NoNewPrivileges = true;
      LockPersonality = true;
      RestrictRealtime = true;
      RestrictSUIDSGID = true;
      RestrictNamespaces = true;
      RemoveIPC = true;
      #MemoryDenyWriteExecute = true;
      CapabilityBoundingSet = "";
      AmbientCapabilities = "";
      RestrictAddressFamilies = [
        "AF_INET"
        "AF_INET6"
        "AF_UNIX"
      ];
      SystemCallArchitectures = "native";
      SystemCallFilter = [
        "@system-service"
        "~@privileged"
        "~@resources"
      ];
    };
  };
}
