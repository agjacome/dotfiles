{
  config,
  pkgs,
  lib,
  ...
}:

{
  options = {
    homes.darwin.enable = lib.mkEnableOption "darwin home";
  };

  config = lib.mkIf config.homes.darwin.enable {
    targets.darwin.copyApps.enable = false;
    targets.darwin.linkApps.enable = true;

    home.packages = with pkgs; [
      alacritty
      coreutils-full
      gnused
      helium
      nerd-fonts.monofur
      pinentry_mac
      raycast
      spotify
      unixtools.watch

      (tableplus.overrideAttrs (_: {
        version = "854";
        src = fetchurl {
          url = "https://files.tableplus.com/macos/854/TablePlus.dmg";
          hash = "sha256-h5AGZii/fIDBdxdPMCgF+UOXpxEJsGbLJT2AtLre50Q=";
        };
      }))
    ];
  };
}
