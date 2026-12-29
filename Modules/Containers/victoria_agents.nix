{ config, ... }: {
  services = {
    vmagent = {
      enable = true;
      remoteWrite = {
        url = "https://victoria-metrics.cougar-betelgeuse.ts.net";
      };
    };
    vlagent = {
      enable = true;
      remoteWrite = {
        url = "https://victoria-logs.cougar-betelgeuse.ts.net";
      };
    };
  };
}
