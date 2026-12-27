{
  config,
  pkgs,
  lib,
  ...
}:
let
  Hardening = {
    # Filesystem isolation
    ProtectSystem = "strict";
    ProtectHome = true;
    PrivateTmp = true;
    ProtectProc = "invisible";
    ProcSubset = "pid";

    # Kernel & Hardware protection
    ProtectKernelTunables = true;
    ProtectKernelModules = true;
    ProtectKernelLogs = true;
    ProtectControlGroups = true;
    ProtectClock = true;
    ProtectHostname = true;

    # Privilege & Capability restrictions
    NoNewPrivileges = true;
    CapabilityBoundingSet = "";
    AmbientCapabilities = "";
    RestrictSUIDSGID = true;
    LockPersonality = true;
    RestrictRealtime = true;
    RestrictNamespaces = true;
    RemoveIPC = true;
    UMask = "0077";

    # Network & Syscall filtering
    RestrictAddressFamilies = [
      "AF_UNIX"
      "AF_INET"
      "AF_INET6"
    ];
    SystemCallArchitectures = "native";
    SystemCallFilter = [
      "@system-service"
      "~@privileged"
      "~@resources"
    ];
  };
in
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
  systemd.services.immich-server.serviceConfig = Hardening // {

    SystemCallFilter = lib.mkForce [
      "@system-service"
      "~@privileged"
    ];
    DevicePolicy = "closed";
    DeviceAllow = [
      "/dev/dri/renderD128 rw"
      "/dev/dri/card0 rw"
    ];
    ReadWritePaths = [
      config.services.immich.mediaLocation
      "/var/lib/immich"
    ];
  };

  systemd.services.immich-machine-learning.serviceConfig = Hardening // {
    ReadWritePaths = [
      "/var/cache/immich"
      "/var/lib/immich"
    ];
  };

}
