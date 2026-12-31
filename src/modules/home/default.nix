{
  usr,
  pkgs,
  sys,
  lib,
  globals,
  inputs,
  config,
  ...
}:
let
  inherit (lib) mkDefault;
in
{
  imports = [
    ./sh
    ./nixGL
    ./generic
    ./wm
    ./dev
    ./style
    ./work
    ./file
    ./media
    ./net
    ./office
    ./social
    ./user
    ./utils
    ./io
    ./custom
  ];

  inherit (globals) nixpkgs;
  nix = globals.nix inputs config;

  targets.genericLinux.enable = sys.genericLinux;
  programs.home-manager.enable = mkDefault true;
  home = {
    inherit (usr) username;
    homeDirectory = "${usr.homeDir}";
    preferXdgDirectories = true;

    sessionVariables = mkDefault {
      LOCALES_ARCHIVE = "${pkgs.glibcLocales}/lib/locale/locale-archive";
    };
  };
}
