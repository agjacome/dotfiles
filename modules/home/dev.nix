{
  config,
  pkgs,
  lib,
  ...
}:

let
  # Temporary bump from nixpkgs#600120 until 1.9.0 lands in nixpkgs-unstable.
  pi-coding-agent = pkgs.pi-coding-agent.overrideAttrs (
    finalAttrs: _: {
      version = "1.9.0";
      src = pkgs.fetchFromGitHub {
        owner = "earendil-works";
        repo = "pi";
        tag = "v${finalAttrs.version}";
        hash = "sha256-TXIHwgGwwzD1bA2OSquy9t3pR2bqOX5+lBshIEy+HQw=";
      };
      npmDeps = pkgs.fetchNpmDeps {
        inherit (finalAttrs) src postPatch;
        name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
        hash = "sha256-O2hN8C6Db/EQZAv2pvgjjsdFQFpcgbSy0CSlDWkkagw=";
      };
      modelData = pkgs.fetchurl {
        url = "https://registry.npmjs.org/@earendil-works/pi-ai/-/pi-ai-${finalAttrs.version}.tgz";
        hash = "sha256-3JxL64Utm5fMmaU8mVDW99NT4wyyvFXehpAYCvZrC1w=";
      };
    }
  );
in
{
  options = {
    homes.dev.enable = lib.mkEnableOption "dev home";
  };

  config = lib.mkIf config.homes.dev.enable {
    home.packages = with pkgs; [
      # editor
      neovim
      tree-sitter

      # language servers
      bash-language-server
      dockerfile-language-server
      lua-language-server
      marksman
      nixd
      taplo
      vscode-langservers-extracted
      yaml-language-server

      # git
      delta
      gh
      gh-markdown-preview
      git
      git-annex
      git-machete
      jujutsu
      mr

      # ai
      antigravity-cli
      claude-code
      pi-coding-agent

      # tools
      cloc
      direnv
      fnm
      gnumake
      graphviz
      gron
      jq
      nixfmt
      parallel
      sqlit-tui
      vimv
    ];
  };
}
