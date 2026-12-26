{
  usr,
  lib,
  config,
  pkgs,
  globals,
  ...
}:
let
  inherit (lib)
    mkOption
    types
    mkIf
    mkMerge
    optionals
    ;
  cfg = config.u.dev.github;
in
{
  options.u.dev.github.enable = mkOption {
    type = types.bool;
    default = config.u.dev.git.enable;
  };

  config = mkIf cfg.enable {
    home.packages = with pkgs; [ gh ];
    # i Am GoNnA uSe My CoNfIg FiLe As StAtE iNsTeAd Of XDG_STATE_HOME
    programs.gh = {
      enable = false;
      gitCredentialHelper.enable = false;
      package = pkgs.gh;
      hosts = {
        # TODO:
        "github.com" = {
          user = "omega-800";
        };
      };
      settings = {
        inherit (usr) editor;
        git_protocol = "https";
        prompt = "enabled";
        # TODO:
        aliases = {
          frk = "repo fork --clone";
        };
      };
    };
  };
}
