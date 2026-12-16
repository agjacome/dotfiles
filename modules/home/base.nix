{
  config,
  pkgs,
  lib,
  inputs,
  ...
}:

let
  fzf-fish =
    if pkgs.stdenv.hostPlatform.isDarwin then
      pkgs.fishPlugins.fzf-fish.overrideAttrs (old: {
        doCheck = false;
        meta = old.meta // {
          broken = false;
        };
      })
    else
      pkgs.fishPlugins.fzf-fish;

  pass = pkgs.pass.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      substituteInPlace src/password-store.sh \
        --replace-fail 'local copy_cmd=( wl-copy )' 'local copy_cmd=( wl-copy --sensitive )'
    '';
  });
in
{
  imports = [ inputs.nix-index-database.homeModules.nix-index ];

  options = {
    homes.base.enable = lib.mkEnableOption "base home";

    user.name = lib.mkOption { type = lib.types.str; };
    user.home = lib.mkOption { type = lib.types.str; };
  };

  config = lib.mkIf config.homes.base.enable {
    home.username = config.user.name;
    home.homeDirectory = config.user.home;

    nix.package = lib.mkDefault pkgs.nix;
    nix.settings = {
      experimental-features = "nix-command flakes";
      http2 = false;

      substituters = [
        "https://cache.nixos.org/"
        "https://nix-community.cachix.org"
        "https://nixpkgs-unfree.cachix.org"
      ];

      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "nixpkgs-unfree.cachix.org-1:hqvoInulhbV4nJ9yJOEr+4wxhDV4xq2d1DK7S6Nj6rs="
      ];
    };

    home.packages = with pkgs; [
      bash
      bat
      bc
      cachix
      chezmoi
      comma
      curl
      diceware
      dos2unix
      fd
      fish
      fishPlugins.autopair
      fishPlugins.done
      fishPlugins.foreign-env
      fzf-fish
      fzf
      gnupg
      home-manager
      htop
      imagemagick
      kalker
      less
      openssh
      pass
      pinentry-tty
      rclone
      ripgrep
      rsync
      wget
      speedtest-cli
      tldr
      tmux
      tmuxPlugins.sensible
      tmuxPlugins.yank
      tor
      tree
      zoxide
    ];

    services.home-manager.autoExpire = {
      enable = true;
      frequency = "daily";
      timestamp = "-3 days";
      store = {
        cleanup = true;
        options = "--delete-older-than 3d";
      };
    };

    home.stateVersion = "25.11";
  };
}
