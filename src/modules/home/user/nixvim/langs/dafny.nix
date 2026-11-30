{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkBefore;
  inherit (builtins) elem;
  enabled = elem "dafny" config.u.user.nixvim.langSupport;
  inherit (config.programs.nixvim) plugins;
in
{
  config.programs.nixvim = mkIf enabled {
    extraPlugins = [ pkgs.vimPlugins.vim-loves-dafny ];

    plugins = {
      lsp.servers = mkIf plugins.lsp.enable {
        dafny = {
          enable = true;
          autostart = true;
          filetypes = [
            "dfy"
            "dafny"
          ];
        };
      };
    };
  };
}
