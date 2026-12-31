{
  usr,
  sys,
  pkgs,
  lib,
  PATHS,
  ...
}:
{
  # TODO: xdg.userDirs
  envVars = rec {
    #  FIXME:
    LYNX_CFG = "${XDG_CONFIG_HOME}/lynx/lynx.cfg";

    MANPAGER = "less -R --use-color -Dd+r -Du+g -Dk+m -Ds+c";
    HOME = usr.homeDir;
    BROWSER = usr.browser;
    XDG_CACHE_HOME = "${HOME}/.cache";
    XDG_CONFIG_HOME = "${HOME}/.config";
    XDG_DATA_HOME = "${HOME}/.local/share";
    XDG_STATE_HOME = "${HOME}/.local/state";
    XDG_BIN_HOME = "${HOME}/.local/bin";
    XDG_RUNTIME_DIR = "/run/user/$(id -u)";

    XDG_DESKTOP_DIR = "${HOME}/desk";
    XDG_DOCUMENTS_DIR = "${HOME}/doc";
    XDG_DOWNLOAD_DIR = "${HOME}/dl";
    XDG_MUSIC_DIR = "${MEDIA_DIR}/music";
    XDG_PICTURES_DIR = "${MEDIA_DIR}/img";
    XDG_VIDEOS_DIR = "${MEDIA_DIR}/vid";
    XDG_PUBLICSHARE_DIR = "${MISC_DIR}/share";
    XDG_TEMPLATES_DIR = "${MISC_DIR}/templ";

    # FIXME: only wayland?
    XDG_CURRENT_DESKTOP = usr.wm;
    XDG_SESSION_DESKTOP = usr.wm;
    XDG_SESSION_TYPE = usr.wmType;

    MAILPATH = "${XDG_DOCUMENTS_DIR}/mail";
    CONTACTPATH = "${XDG_DOCUMENTS_DIR}/contacts";
    CALPATH = "${XDG_DOCUMENTS_DIR}/cal";
    MEDIA_DIR = "${XDG_DOCUMENTS_DIR}/media";
    MISC_DIR = "${XDG_DOCUMENTS_DIR}/misc";
    # FIXME: kde?
    # GTK2_RC_FILES = lib.mkForce "${XDG_CONFIG_HOME}/gtk-2.0/gtkrc";
    # XCURSOR_PATH = lib.mkForce "$XCURSOR_PATH\${XCURSOR_PATH:+:}${HOME}/.nix-profile/share/icons:/usr/share/icons:/usr/share/pixmaps:${XDG_DATA_HOME}/icons";
    WORKSPACE_DIR = "${HOME}/ws";
    NIXOS_CONFIG = "${WORKSPACE_DIR}/nixos-config";

    SCRIPTS_DIR = "${WORKSPACE_DIR}/scripts";
    SCREENSHOTS_DIR = "${XDG_PICTURES_DIR}/screenshots";
    SHELLDIR = "${XDG_STATE_HOME}/shell";
    HISTFILE = "${SHELLDIR}/history";
    PASSWORD_STORE_DIR = "${XDG_DATA_HOME}/pass";
    GNUPGHOME = lib.mkForce "${XDG_DATA_HOME}/gnupg";
    GOPATH = "${XDG_DATA_HOME}/go";
    GOBIN = "${XDG_BIN_HOME}/go";
    IPYTHONDIR = "${XDG_CONFIG_HOME}/ipython";
    PYTHONSTARTUP = "${XDG_CONFIG_HOME}/python/pythonrc";
    JUPYTER_CONFIG_DIR = "${XDG_CONFIG_HOME}/jupyter";
    XINITRC = "${XDG_CONFIG_HOME}/X11/xinitrc";
    ZDOTDIR = "${XDG_CONFIG_HOME}/zsh";
    ZCOMPDUMP = ''${XDG_CACHE_HOME}/zsh/zcompdump-"$ZSH_VERSION"'';
    # XAUTHORITY = "${XDG_RUNTIME_DIR}/Xauthority";
    XAUTHORITY = "${HOME}/.Xauthority";
    XRESOURCES = "${XDG_CONFIG_HOME}/X11/xresources";
    TMUX_PLUGIN_MANAGER_PATH = "${XDG_DATA_HOME}/tmux/plugins";
    QT_QPA_PLATFORMTHEME = lib.mkDefault "qt5ct";

    NPM_CONFIG_USERCONFIG = "${XDG_CONFIG_HOME}/npm/npmrc";
    NPM_PREFIX = "${XDG_DATA_HOME}/npm";
    NPM_CACHE = "${XDG_CACHE_HOME}/npm";
    NPM_INIT_MODULE = "${XDG_CONFIG_HOME}/npm/config/npm-init.js";
    NPM_TMP = "${XDG_RUNTIME_DIR}/npm";

    SSH_ASKPASS = "";
    GIT_ASKPASS = "";
    PATH = "$PATH:${XDG_BIN_HOME}";
    EDITOR = usr.editor;

    # XKB_DEFAULT_LAYOUT = "de";
    # GTK_IM_MODULE = "fcitx";
    # QT_IM_MODULE = "fcitx";
    # SDL_IM_MODULE = "fcitx";
    # XMODIFIERS = "@im=fcitx";
    # GLFW_IM_MODULE = "ibus";
  };
  sshConfig = {
    kexAlgorithms = [
      "curve25519-sha256"
      "curve25519-sha256@libssh.org"
      "diffie-hellman-group16-sha512"
      "diffie-hellman-group18-sha512"
      "diffie-hellman-group-exchange-sha256"
      "sntrup761x25519-sha512@openssh.com"
    ];
    macs = [
      "hmac-sha2-512-etm@openssh.com"
      "hmac-sha2-256-etm@openssh.com"
      "umac-128-etm@openssh.com"
    ];
    ciphers = [
      "aes256-ctr"
      "aes192-ctr"
      "aes128-ctr"
    ];
    hostKeyAlgorithms = [
      "ssh-ed25519"
      "rsa-sha2-512"
      "rsa-sha2-256"
    ];
  };
  styling =
    let
      theme = import (PATHS.THEMES + /${usr.theme}.nix);
    in
    {
      icons = {
        enable = true;
        # package = pkgs.papirus-icon-theme;
        # light = "Papirus-light";
        # dark = "Papirus-dark";
        package = pkgs.zafiro-icons;
        light = "Zafiro-icons-Light";
        dark = "Zafiro-icons-Dark";
      };
      colors = theme.scheme;
      cursor = lib.mkIf (!usr.minimal) {
        package = pkgs.bibata-cursors;
        name = "Bibata-Modern-Ice";
        size = 32;
      };
      polarity = if theme.dark then "dark" else "light";
      image = pkgs.fetchurl (if (lib.isList theme.bg) then (lib.elemAt theme.bg 0) else theme.bg);
      fonts =
        let
          monospace = {
            name = usr.font;
            package = usr.fontPkg;
          };
        in
        {
          inherit monospace;
          serif = monospace;
          sansSerif = monospace;
          emoji = lib.mkIf (!usr.minimal) {
            name = "Noto Color Emoji";
            package = pkgs.noto-fonts-emoji-blob-bin;
          };
          sizes = {
            terminal = 18;
            applications = 12;
            popups = 12;
            desktop = 12;
          };
        };
    };

  nix = inputs: config: {
    package = pkgs.lixPackageSets.stable.lix;
    # TODO: registry = (mapAttrs (_: flake: { inherit flake; }) flakeInputs) // {
    # https://github.com/NixOS/nixpkgs/pull/388090
    #   nixpkgs = lib.mkForce { flake = inputs.nixpkgs; };
    # };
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

    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    settings = {
      auto-optimise-store = true;
      min-free = 40 * 1024 * 1024 * 1024; # "40G";

      nix-path = [
        "nixpkgs=${inputs.nixpkgs}"
        # "repl=${toString ./.}/repl.nix"
        # "/nix/var/nix/profiles/per-user/root/channels"
      ];
      keep-outputs = lib.elem "developer" sys.flavors; # Nice for developers
      keep-derivations = lib.elem "developer" sys.flavors; # Idem
      substitute = "true";
      access-tokens = [ ];
      extra-substituters = [
        "https://cache.nixos.org"
        "https://crane.cachix.org"
        "https://isabelroses.cachix.org"
        "https://nix-community.cachix.org"
        "https://nixpkgs-wayland.cachix.org"
        "https://viperml.cachix.org"
        "https://cache.lix.systems"
        "https://microvm.cachix.org"
        "https://afnix-hydra.s3-bulk-web.afnix.fr/"
      ];
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
        "crane.cachix.org-1:8Scfpmn9w+hGdXH/Q9tTLiYAE/2dnJYRJP7kl80GuRk="
        "isabelroses.cachix.org-1:mXdV/CMcPDaiTmkQ7/4+MzChpOe6Cb97njKmBQQmLPM="
        "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        "nixpkgs-wayland.cachix.org-1:3lwxaILxMRkVhehr5StQprHdEo4IrE8sRho9R9HOLYA="
        "viperml.cachix.org-1:qZhKBMTfmcLL+OG6fj/hzsMEedgKvZVFRRAhq7j8Vh8="
        "cache.lix.systems:aBnZUw8zA7H35Cz2RyKFVs3H4PlGTLawyY5KRbvJR8o="
        "microvm.cachix.org-1:oXnBc6hRE3eX5rSYdRyMYXnfzcCxC7yKPTbZXALsqys="
        "afnix:oqt801y+IwJ09XRtNDQYCKb7zuCw9DQXQk8fDWPkwxM="
      ];
      cores = 0;
      # max-jobs = 2;
      max-jobs = "auto";

      extra-experimental-features = [
        "nix-command"
        "flakes"
      ];
      #bash-prompt = "> ";
      # system-features = "kvm";
      use-xdg-base-directories = true;
      # TODO: check if lon causes any problems
      # sandbox = sys.paranoid;
      experimental-features = [
        "nix-command"
        "flakes"
      ]
      ++ lib.optional (lib.versionOlder (lib.versions.majorMinor config.nix.package.version) "2.22") "repl-flake";

      # FIXME: lon
      trusted-users = lib.mkForce [
        "root"
        "@wheel"
        usr.username
      ];

    };
    daemonCPUSchedPolicy = lib.mkDefault "batch";
    daemonIOSchedClass = lib.mkDefault "idle";
    daemonIOSchedPriority = lib.mkDefault 7;

    # De-duplicate store paths using hardlinks except in containers
    # where the store is host-managed.
    # optimise.automatic = (!sys.isContainer);
  };

  nixpkgs = {
    config = {
      allowUnfree = lib.mkDefault true;
      # FIXME:
      problems.handlers."gtk+".broken = "warn";
    };
    overlays = [
      (_: prev: {
        inherit (prev.lixPackageSets.stable)
          nixpkgs-review
          nix-eval-jobs
          nix-fast-build
          colmena
          ;
      })
    ];
  };
}
