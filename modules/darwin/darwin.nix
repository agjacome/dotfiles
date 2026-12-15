{
  config,
  pkgs,
  lib,
  ...
}:

{
  options = {
    systems.darwin.enable = lib.mkEnableOption "darwin system";

    user.name = lib.mkOption { type = lib.types.str; };
  };

  config = lib.mkIf config.systems.darwin.enable {
    nix = {
      gc = {
        automatic = true;
        interval = [
          {
            Hour = 3;
            Minute = 15;
          }
        ];
        options = "--delete-older-than 3d";
      };
      optimise.automatic = true;
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        extra-substituters = [
          "https://nix-community.cachix.org"
          "https://nixpkgs-unfree.cachix.org"
        ];
        extra-trusted-public-keys = [
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
          "nixpkgs-unfree.cachix.org-1:hqvoInulhbV4nJ9yJOEr+4wxhDV4xq2d1DK7S6Nj6rs="
        ];
        trusted-users = [ config.user.name ];
      };
    };

    system = {
      stateVersion = 5;

      defaults = {
        dock = {
          autohide = true;
          autohide-delay = 0.0;
          autohide-time-modifier = 0.0;
          expose-animation-duration = 0.0;
          launchanim = false;
          mru-spaces = false;
          orientation = "bottom";
          show-process-indicators = true;
          show-recents = false;
          showhidden = true;
          tilesize = 42;
          wvous-bl-corner = 1;
          wvous-br-corner = 1;
          wvous-tl-corner = 1;
          wvous-tr-corner = 1;
        };

        finder = {
          AppleShowAllExtensions = true;
          AppleShowAllFiles = true;
          CreateDesktop = true;
          FXDefaultSearchScope = "SCcf";
          FXPreferredViewStyle = "Nlsv";
          QuitMenuItem = true;
          ShowPathbar = true;
          ShowStatusBar = false;
          _FXShowPosixPathInTitle = false;
        };

        NSGlobalDomain = {
          KeyRepeat = 1;
          InitialKeyRepeat = 10;
          NSAutomaticWindowAnimationsEnabled = false;
          NSWindowResizeTime = 0.001;
          NSScrollAnimationEnabled = false;
          NSUseAnimatedFocusRing = false;
        };

        CustomUserPreferences = {
          "com.apple.finder" = {
            ShowExternalHardDrivesOnDesktop = true;
            ShowHardDrivesOnDesktop = false;
            ShowRemovableMediaOnDesktop = true;
            _FXSortFoldersFirst = true;
            DisableAllAnimations = true;
          };

          "com.apple.spaces" = {
            "spans-displays" = false;
          };

          "com.apple.dock" = {
            workspaces-edge-delay = 0.0;
            workspace-auto-swoosh = false;
          };

          "com.apple.Accessibility" = {
            ReduceMotionEnabled = 1;
          };
        };
      };

      keyboard = {
        enableKeyMapping = true;
        remapCapsLockToEscape = true;
      };
    };

    homebrew = {
      enable = true;

      global = {
        autoUpdate = false;
        brewfile = true;
      };

      onActivation = {
        autoUpdate = false;
        cleanup = "zap";
        upgrade = false;
      };

      casks = [
        "amethyst"
        "steermouse"
      ];
    };
  };
}
