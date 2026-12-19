{ pkgs, lib, ... }: {
  services.immich-public-proxy = {
    enable = true;
    immichUrl = "https://immich.cougar-betelgeuse.ts.net";
    settings = {
      PUBLIC_BASE_URL = "pics.irrelevancyisthygoal.com";
      port = 3000;
      showHomePage = true;
      allowDownloadAll = 1; # 0 = off, 1 = follow Immich share link, 2 = always on
      downloadOriginalPhoto = true;
      downloadRawPhoto = true;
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
