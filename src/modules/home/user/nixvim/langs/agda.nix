{
  config,
  lib,
  pkgs,
  ...
}:
let
  inherit (lib) mkIf mkBefore;
  inherit (builtins) elem;
  enabled = elem "agda" config.u.user.nixvim.langSupport;
  inherit (config.programs.nixvim) plugins;
in
{
  config.programs.nixvim = mkIf enabled {
    plugins = {
      cornelis = {
        enable = true;
        autoLoad = true;
      };
    };
    extraConfigLua = ''
      vim.g.cornelis_no_agda_input = 1
    '';
    extraConfigVim = ''
      let g:cornelis_no_agda_input = 1
    '';
    autoCmd =
      map
        (c: {
          pattern = "agda";
          event = "FileType";
          command = "nnoremap ${c}";
        })
        [
          "<leader>al :CornelisLoad<CR>"
          "<leader>ar :CornelisRefine<CR>"
          "<leader>ad :CornelisMakeCase<CR>"
          "<leader>a, :CornelisTypeContext<CR>"
          "<leader>a. :CornelisTypeContextInfer<CR>"
          "<leader>an :CornelisSolve<CR>"
          "<leader>aa :CornelisAuto<CR>"
          "<leader>ad :CornelisGoToDefinition<CR>"
          "[/         :CornelisPrevGoal<CR>"
          "]/         :CornelisNextGoal<CR>"
          "<C-A>      :CornelisInc<CR>"
          "<C-X>      :CornelisDec<CR>"
        ];
  };
}
