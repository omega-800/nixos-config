{
  usr,
  sys,
  lib,
  config,
  pkgs,
  inputs,
  ...
}:
let
  inherit (lib) types mkIf mkOption;
  cfg = config.u.dev.slop;
in
{
  options.u.dev.slop.enable = mkOption {
    type = types.bool;
    default = # config.u.dev.enable && usr.extraBloat
      false;
  };

  config = mkIf cfg.enable {

    services.ollama.enable = true;
    home.packages = with pkgs; [
      ollama
    ];
    programs.opencode = {
      # FIXME:

      package =
        (import (fetchGit {
          name = "nixpkgs_opencode";
          url = "https://github.com/NixOS/nixpkgs/";
          ref = "refs/heads/nixpkgs-unstable";
          rev = "7a0f122f5090cf4c2ade2a13a0e229d4e19ba71f";
          shallow = true;
        }) { inherit (pkgs.stdenv.hostPlatform) system; }).opencode;
      enable = true;
      # bruh this is pretty useless
      # package = inputs.opencode-vim.packages.${sys.system}.opencode;
      web.enable = false;
      enableMcpIntegration = true;
      settings = {
        autoshare = false;
        autoupdate = false;
        plugin = [
          "openslimedit@latest"
          "@tarquinen/opencode-dcp@latest"
          "opencode-snip@latest"
        ];
        compaction = {
          auto = true;
          buffer = "10%";
        };
        provider = {
          llmhub-ost = {
            options = {
              baseURL = "https://api.llmhub.infs.ai/v1";
            };
            models =
              let
                lim = {
                  limit = {
                    context = 72922;
                    input = 72922;
                    output = 999999999;
                  };
                };
              in
              {
                "Qwen3.8-27B" = lim;
                "DeepSeek-V4-Flash-0731" = lim;
                "GLM-5.3-Flash" = lim;
                "gemma-3-1b-it" = lim;
              };
          };
        };
      };
      tui.keybinds = {
        "app_exit" = "ctrl+c,<leader>q";
        "messages_half_page_up" = "ctrl+u";
        "messages_half_page_down" = "ctrl+d";
      };
    };
  };
}
