{
  config,
  pkgs,
  inputs,
  ...
}:

{
  imports = [
    ./server.nix
    ./common/programs/gaming.nix
    ./common/programs/home-pkgs-desktop.nix
    ./common/Desktop/Niri/niri-home.nix
    ./common/Desktop/themeing/stylix.nix
    inputs.sops-nix.homeManagerModules.sops
  ];
  sops.age.keyFile = "${config.home.homeDirectory}/.config/sops/age/keys.txt";
  xdg.userDirs.enable = true;
  programs.fish.enable = true;
  programs.zoxide.enable = true;
  programs.zoxide.enableFishIntegration = true;
  programs.helix.enable = true;
}
