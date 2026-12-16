{
  pkgs,
  config,
  sops,
  ...
}:
{
  home.packages = [ pkgs.halloy ];
  sops = {
    secrets = {
      "halloy/server" = {
        sopsFile = ../../../secrets/desktop/halloy.yaml;
      };
      "halloy/username" = {
        sopsFile = ../../../secrets/desktop/halloy.yaml;
      };
      "halloy/password" = {
        sopsFile = ../../../secrets/desktop/halloy.yaml;
      };
    };
    templates."halloy-config.toml" = {
      path = "${config.xdg.configHome}/halloy/config.toml";
      content = ''
        [servers.bouncer]
        nickname = "irrelevancy"
        server = "${config.sops.placeholder."halloy/server"}"
        port = 6697
        use_tls = true

        [servers.bouncer.sasl.plain]
        username = "${config.sops.placeholder."halloy/username"}"
        password = "${config.sops.placeholder."halloy/password"}"
      '';
    };
  };
}
