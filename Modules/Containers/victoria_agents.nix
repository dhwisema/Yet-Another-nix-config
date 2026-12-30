{ config, ... }: {
  services = {
    vmagent = {
      enable = true;
      remoteWrite = {
        url = "https://victoria-metrics.cougar-betelgeuse.ts.net/api/v1/write";
      };
      checkConfig = true;
      #i fear i fear this makes me hate nixos
      #wdym i needed to go browse the discourse for a config to look at raaah
      #this is also an issue with me
      prometheusConfig = {
        scrape_configs = [
          {
            job_name = "comin";
            scrape_interval = "30s";
            static_configs = [
              {
                targets = [ "127.0.0.1:4243" ];
                labels = {
                  instance = config.networking.hostName;
                  type = "comin";
                };
              }

            ];
          }

        ];
      };
    };
    vlagent = {
      enable = true;
      remoteWrite = {
        url = "https://victoria-logs.cougar-betelgeuse.ts.net/api/v1/write";
      };
    };
  };
}
