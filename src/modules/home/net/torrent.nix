{
  usr,
  lib,
  config,
  ...
}:
let
  cfg = config.u.net.torrent;
  inherit (lib)
    mkIf
    types
    mkOption
    ;
in
{
  options.u.net.torrent.enable = mkOption {
    type = types.bool;
    default = config.u.net.enable && (!usr.minimal);
  };

  config = mkIf cfg.enable {
    programs.rtorrent = mkIf cfg.enable {
      enable = true;
      extraConfig = ''
        protocol.encryption.set = allow_incoming,try_outgoing,enable_retry

        network.listen.port.range.set = 51413-51413
        network.listen.port.random.set = no
      '';
    };
  };
}
