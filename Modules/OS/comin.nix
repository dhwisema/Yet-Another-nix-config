{
  inputs,
  pkgs,
  config,
  ...
}:
let
  comin = config.services.comin.package;
  ripgrep = pkgs.ripgrep;
  coreutils = pkgs.coreutils;
  systemd = pkgs.systemd;
  script-name = "comin-reboot-if-needed";
  rebootScriptDerivation = (
    pkgs.writeShellScriptBin script-name ''
      if ${comin}/bin/comin status | ${ripgrep}/bin/rg -q 'Need to reboot: yes'; then
        if ! ${coreutils}/bin/sleep 5; then
          echo "Warning: sleep failed, proceeding to reboot anyway" >&2
        fi
        ${systemd}/bin/systemctl reboot
      fi
    ''
  );
  rebootScript = "${rebootScriptDerivation}/bin/${script-name}";
in
{
  imports = [
    inputs.comin.nixosModules.comin
  ];
  nixpkgs.overlays = [
    inputs.comin.overlays.default
  ];
  services.comin = {
    enable = true;
    remotes = [
      {
        name = "origin";
        url = "https://github.com/dhwisema/Yet-Another-nix-config.git";
        branches.main.name = "main";
      }
    ];
    postDeploymentCommand = rebootScript;

  };
  systemd.services.comin.serviceConfig = {
    ProtectKernelTunables = true;
    ProtectKernelModules = true;
    ProtectKernelLogs = true;
    ProtectControlGroups = true;
    ProtectClock = true;
    ProtectHostname = true;
    PrivateDevices = true;
    PrivateTmp = true;
    #ProtectHome = true;
    LockPersonality = true;
    MemoryDenyWriteExecute = true;
    RestrictRealtime = true;
    RestrictSUIDSGID = true;

    SystemCallArchitectures = "native";
    RestrictAddressFamilies = [
      "AF_UNIX"
      "AF_INET"
      "AF_INET6"
      "AF_NETLINK"
    ];
    RestrictNamespaces = true;
  };

}
