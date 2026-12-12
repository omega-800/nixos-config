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
    programs.opencode = {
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
        provider = {
          llmhub-ost = {
            options = {
              baseURL = "https://api.llmhub.infs.ai/v1";
            };
            models = {
              "Qwen3.8-27B" = { };
              "DeepSeek-V4-Flash-0731" = { };
              "GLM-5.3-Flash" = { };
              "gemma-3-1b-it" = { };
            };
          };
        };
      };
      # TODO: migrate tui config
      cli.keybinds = {
        "app_exit" = "ctrl+c,<leader>q";
        "messages_half_page_up" = "ctrl+u";
        "messages_half_page_down" = "ctrl+d";
      };
    };
    home.packages = with pkgs; [
      ollama
    ];
  };
}
