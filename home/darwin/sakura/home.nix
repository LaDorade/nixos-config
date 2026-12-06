{
  # config,
  # lib,
  pkgs,
  # mainUser,
  ...
}:
let
in
{
  imports = [
    ../common.nix
    ../../modules/emacs.nix
    ../../modules/obsidian.nix
    ../../modules/dev.nix
    ../../modules/neovim.nix
  ];

  neovim = {
    enable  = true;
    useLsps = true;
  };

  devEnvs = {
    enable            = true; # Enable global dev environment
    # goEnv.enable      = true;
    # haskellEnv.enable = true;
    nodeEnv.enable    = true;
    odinEnv.enable    = true;
    phpEnv.enable     = true;
    rustEnv.enable    = true;
    # zigEnv.enable     = true;
  };

  home.packages = with pkgs; [
    yt-dlp
    gdb
  ];

  # https://home-manager-options.extranix.com/?query=programs.nh.flake&release=master
  programs.nh.flake = "/Users/sakura/Documents/Code/nix/nixos-config";

  # Version de la config, doit rester constante après première install
  home.stateVersion = "25.05";
}
