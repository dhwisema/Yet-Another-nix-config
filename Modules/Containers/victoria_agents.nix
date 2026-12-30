{ config, ... }: {
  services = {
    vmagent = {
      enable = true;
      remoteWrite = {
        url = "https://victoria-metrics.cougar-betelgeuse.ts.net";
      };
      checkConfig = true;
      #i fear i fear this makes me hate nixos
      #wdym i needed to go browse the discourse for a config to look at raaah
      #this is also an issue with me
      prometheusConfig = {
        scrape_configs = [
          {
            job_name = "comin";
            scrape_interval = "60s";
            static_configs = [
              {
                targets = [ "127.0.0.01:4243" ];
                labels = {
                  instace = config.networking.hostName;
                  type = "comin";
                };
              }

            ];
          }
          {

          }

        ];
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
