{
  lib,
  config,
  pkgs,
  ...
}:
{
  config = {
    sops.secrets."email" = {
      owner = config.services.caddy.user;
      group = config.services.caddy.group;
      sopsFile = ../../secrets/email.yaml;
      format = "yaml";
    };
    services.caddy = {
      enable = true;
      enableReload = true;
      package = pkgs.caddy.withPlugins {
        plugins = [ "github.com/tailscale/caddy-tailscale@v0.0.0-20260826180304-de41b249af4f" ];
        hash = "sha256-UTpKsbriOMTfgG36Y1VL1hPQUNhJzPmTyMUXi0WycAA=";
      };

      extraConfig = ''
        (public) {
          header Strict-Transport-Security "max-age=63072000; includeSubDomains; preload"
          tls {
            issuer acme {
              profile shortlived
            }
          }
        }
      '';

      globalConfig = ''
        email {import ${config.sops.secrets."email".path}}
        grace_period 10s
        metrics {
          per_host
        }

        tailscale {
          ephemeral
        }
      '';

      logFormat = ''
        level INFO
        output stdout
        format json {
          message_key "_msg"
        }
      '';

    };

    networking.firewall = {
      allowedTCPPorts = [
        80
        443
      ];
      allowedUDPPorts = [ 443 ];
    };
    systemd.services.caddy.serviceConfig = {
      #EnvironmentFile = "/var/keys/caddy-environment";
      RuntimeDirectory = "caddy";
      RuntimeDirectoryMode = "0750";

      CapabilityBoundingSet = [ "CAP_NET_BIND_SERVICE" ];
      LockPersonality = true;
      MemoryDenyWriteExecute = true;
      ProcSubset = "pid";
      ProtectClock = true;
      ProtectControlGroups = "strict";
      ProtectHostname = true;
      ProtectKernelLogs = true;
      ProtectKernelModules = true;
      ProtectKernelTunables = true;
      ProtectProc = "invisible";
      ProtectSystem = "strict";
      RemoveIPC = true;
      RestrictAddressFamilies = [
        "AF_INET"
        "AF_INET6"
        "AF_NETLINK"
        "AF_UNIX"
      ];
      RestrictNamespaces = true;
      RestrictRealtime = true;
      RestrictSUIDSGID = true;
      SystemCallArchitectures = "native";
      SystemCallFilter = [ "@system-service" ];
      UMask = "0077";
    };
  };

}
