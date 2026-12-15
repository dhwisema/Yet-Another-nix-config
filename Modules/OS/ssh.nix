{
  config,
  lib,
  pkgs,
  username,
  role,
  ...
}:
{
  # Enable the OpenSSH daemon.
  services.openssh = {
    enable = true;
    settings = {
      AllowAgentForwarding = false;
      AllowTcpForwarding = false;
      ChallengeResponseAuthentication = false;
      KbdInteractiveAuthentication = false;
      LogLevel = "VERBOSE";
      PasswordAuthentication = false;
      PermitRootLogin = "prohibit-password";
      TCPKeepAlive = true;
      X11Forwarding = false;
    };
  };
  systemd.services.sshd.serviceConfig =
    if role == "server" then
      {
        # Isolate /tmp and /var/tmp
        PrivateTmp = true;

        # Protect kernel parameters, modules, logs, and cgroups
        ProtectKernelTunables = true;
        ProtectKernelModules = true;
        ProtectKernelLogs = true;
        ProtectControlGroups = true;

        # Prevent changes to system clock and hostname
        ProtectClock = true;
        ProtectHostname = true;

        # Restrict network families to IPv4, IPv6, and local Unix sockets
        RestrictAddressFamilies = [
          "AF_UNIX"
          "AF_INET"
          "AF_INET6"
        ];

        # Block realtime scheduling and execution domain changes
        RestrictRealtime = true;
        LockPersonality = true;

        # Disable core dumps
        LimitCORE = 0;
      }
    else
      { };
}
