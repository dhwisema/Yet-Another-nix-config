{
  pkgs,
  config,
  lib,
  ...
}:
{
  sops.secrets."miniflux_admin_env" = {
    sopsFile = ../../secrets/miniflux.env;
    format = "dotenv";
  };
  networking.firewall.trustedInterfaces = [ "tailscale0" ];
  services.miniflux = {
    enable = true;
    adminCredentialsFile = config.sops.secrets."miniflux_admin_env".path;
    config.LISTEN_ADDR = "127.0.0.1:8080";
  };
  systemd.services.miniflux.serviceConfig = {
    # Filesystem & privilege isolation
    NoNewPrivileges = true;
    PrivateTmp = true;
    PrivateDevices = true;
    ProtectSystem = "strict";
    ProtectHome = true;
    ProtectProc = "invisible";
    ProcSubset = "pid";

    # Kernel & namespace hardening
    ProtectKernelTunables = true;
    ProtectKernelModules = true;
    ProtectKernelLogs = true;
    ProtectControlGroups = true;
    ProtectClock = true;
    ProtectHostname = true;
    LockPersonality = true;
    RestrictRealtime = true;
    RestrictSUIDSGID = true;
    RestrictNamespaces = true;
    RemoveIPC = true;
    MemoryDenyWriteExecute = true;

    # Capabilities (drop everything; Miniflux doesn't bind <1024 directly)
    CapabilityBoundingSet = "";
    AmbientCapabilities = "";

    # Network: keep AF_UNIX for local PostgreSQL socket & systemd/journald
    RestrictAddressFamilies = [
      "AF_UNIX"
      "AF_INET"
      "AF_INET6"
    ];

    # Syscalls: native arch + safe baseline
    SystemCallArchitectures = "native";
    SystemCallFilter = [
      "@system-service"
      "~@privileged"
      "~@resources"
    ];
    SystemCallErrorNumber = "EPERM";
  };
}
