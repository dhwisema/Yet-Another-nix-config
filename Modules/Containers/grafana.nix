{
  pkgs,
  lib,
  config,
  ...
}:
{
  services.grafana = {
    enable = true;
    settings.server = {
      http_addr = "127.0.0.1";
      http_port = 3001;
    };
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
