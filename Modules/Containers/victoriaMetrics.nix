{ config, ... }: {
  services.victoriametrics = {
    enable = true;
    #so its already hardened by default thats neat
    #https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/services/databases/victorialogs.nix

    retentionPeriod = "30d";
  };
}
