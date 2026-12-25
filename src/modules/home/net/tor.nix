{
  usr,
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.u.net.tor;
  inherit (lib)
    mkIf
    types
    mkOption
    optionals
    ;
in
{
  options.u.net.tor.enable = mkOption {
    type = types.bool;
    default = config.u.net.enable && (!usr.minimal);
  };

  config = mkIf cfg.enable {
    home.packages =
      with pkgs;
      [
        torsocks
        tor
      ]
      ++ (optionals usr.extraBloat [
        (nixGL tor-browser)
      ]);
  };
}
