{
  config,
  inputs,
  pkgs,
  sys,
  lib,
  globals,
  ...
}:
let
  inherit (lib) mkForce mkMerge;
  inherit (lib.omega.cfg) mkSpecialisation;
in
{
  config = mkMerge [
    (mkSpecialisation "serv" {
      nix = {
        channel.enable = false;
        gc = {
          dates = mkForce "weekly";
          options = mkForce "--delete-older-than 7d";
        };
      };
    })
    {
      #system-manager.allowAnyDistro = sys.genericLinux;
      environment = {
        etc."issue".text = ''

          [1;35m ~ welcome back ~ [0m

        '';
        systemPackages = [
          pkgs.vim
          pkgs.curl
          pkgs.gitMinimal
        ];
      };
      sops.secrets."nixaccesstokens".mode = "0440";

      inherit (globals) nixpkgs;
      nix = mkMerge [
        (globals.nix inputs config)
        {
          settings.extra-platforms = config.boot.binfmt.emulatedSystems;
          extraOptions = ''
            !include ${config.sops.secrets.nixaccesstokens.path}
          '';
          daemonCPUSchedPolicy = lib.mkDefault "batch";
          daemonIOSchedClass = lib.mkDefault "idle";
          daemonIOSchedPriority = lib.mkDefault 7;
          registry.nixpkgs = {
            flake = inputs.nixpkgs;
            to = {
              inherit (pkgs) path;
              type = "path";
              narHash = builtins.readFile (
                pkgs.runCommandLocal "get-nixpkgs-hash" {
                  nativeBuildInputs = [ pkgs.nix ];
                } "nix-hash --type sha256 --sri ${pkgs.path} > $out"
              );
            };
          };
        }
      ];

      services = lib.mkIf (!sys.stable) { gnome.gnome-keyring.enable = true; };

      systemd.services."serial-getty@".environment.TERM = "xterm-256color";
    }
  ];
}
