{
  config,
  pkgs,
  lib,
  ...
}:
{
  #sudo tailscale serve --service=svc:soju --tcp=6697 --bg tcp://localhost:6697
  services = {
    soju = {
      hostName = "cougar-betelgeuse.ts.net";
      enable = true;
      acceptProxyIP = [ "localhost" ];
      tlsCertificate = "/var/lib/soju/cert.pem";
      tlsCertificateKey = "/var/lib/soju/key.pem";
      messageStoreDriver = "db";
      extraConfig = ''
        db postgres "host=/run/postgresql dbname=soju"
      '';
      listen = [
        "ircs://127.0.0.1:6697"
        "http+unix:///run/soju/soju.sock"
        "http+prometheus://localhost:6668"
      ];
    };
    postgresql = {
      enable = true;
      package = pkgs.postgresql_19;
      settings.io_method = "io_uring";
      ensureDatabases = [ "soju" ];
      ensureUsers = [
        {
          name = "soju";
          ensureDBOwnership = true;
        }
      ];
    };
  };

  systemd.services = {
    soju = {
      after = [ "postgresql.target" ];
      requires = [ "postgresql.target" ];
      wants = [ "postgresql.target" ];

      serviceConfig = {
        DynamicUser = lib.mkForce false;
        User = "soju";
        Group = "soju";
        RuntimeDirectoryMode = "0750";

        CapabilityBoundingSet = [ "" ];
        LockPersonality = true;
        MemoryDenyWriteExecute = true;
        NoNewPrivileges = true;
        PrivateDevices = true;
        PrivateTmp = true;
        PrivateUsers = true;
        ProtectHome = true;
        ProtectProc = "invisible";
        ProtectSystem = "strict";
        RestrictAddressFamilies = [
          "AF_INET"
          "AF_INET6"
          "AF_UNIX"
        ];
        RestrictNamespaces = true;
        RestrictRealtime = true;
        SystemCallArchitectures = "native";
        SystemCallFilter = [
          "@system-service"
          "~@privileged @resources"
        ];
        UMask = "0057";
      };
    };
  };

  users = {
    groups.soju = { };
    users.soju = {
      group = "soju";
      isSystemUser = true;
    };
  };

}
