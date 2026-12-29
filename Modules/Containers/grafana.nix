{
  pkgs,
  lib,
  config,
  ...
}:
{
  sops.secrets."secret_key" = {
    sopsFile = ../../secrets/grafana.env;
    owner = config.systemd.services.grafana.serviceConfig.User;
    group = config.systemd.services.grafana.serviceConfig.Group;
    format = "dotenv";
  };
  services.grafana = {
    enable = true;
    settings.log = {
      mode = "console";
      level = "debug";
    };

    settings.security.secret_key = "$__file{${config.sops.secrets.secret_key.path}}";
    settings.server = {
      http_addr = "127.0.0.1";
      http_port = 3001;
    };
    provision.enable = true;
    provision.datasources.settings.apiVersion = 1;
    provision.datasources.settings.datasources = [
      {
        name = "VictoriaMetrics";
        type = "victoriametrics-metrics-datasource";
        access = "proxy";
        url = "http://127.0.0.1:8428";
        isDefault = true;
      }
      {
        name = "VictoriaLogs";
        type = "victoriametrics-logs-datasource";
        access = "proxy";
        url = "http://127.0.0.1:9428";
      }
    ];
    declarativePlugins = with pkgs.grafanaPlugins; [
      victoriametrics-metrics-datasource
      victoriametrics-logs-datasource
    ];

  };
}
