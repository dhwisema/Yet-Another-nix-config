{ pkgs, lib, ... }: {
  services.immich-public-proxy = {
    enable = true;
    immichUrl = "https://immich.cougar-betelgeuse.ts.net";
    port = 3000;
    settings = {
      ipp = {
        allowDownload = 1;
        trustProxy = 1;
        maxZoomQuality = "fullsize";
        gallery = {
          showExpiryDate = true;
        };
        showMetadata = {
          description = {
            caption = true;
          };
          exif = {
            dateTimeOriginal = true;
            fileName = true;
            dimensions = true;
            fileSize = true;
            make = true;
            model = true;
            lensModel = true;
            exposureTime = true;
            iso = true;
            fNumber = true;
            focalLength = true;
          };
          location = {
            state = true;
          };
        };
      };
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
