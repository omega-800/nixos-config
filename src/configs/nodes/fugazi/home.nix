{ pkgs, ... }:
{
  # nixpkgs.config.cudaSupport = true;
  u = {
    media.spicetify.enable = true;
    dev.jetbrains.enable = true;
    dev.slop.enable = true;
    dev.vscode.enable = true;
    io.fcitx5.enable = true;
    # net.luakit.enable = true;
    user.nixvim.langSupport = [
      "agda"
      "c"
      "hs"
      "java"
      "md"
      "nix"
      "plantuml"
      "python"
      "rust"
      "sh"
      "sql"
      "typst"
      "zig"
      "http"
      "tidal"
      "strudel"
      # "yaml"
      # "css"
      # "dart"
      # "docker"
      # "erlang"
      # "ftl"
      # "go"
      # "gql"
      # "js"
      # "html"
      # "latex"
      # "lisp"
      # "lua"
    ];
  };
  home.packages = with pkgs; [
    godot
  ];
}
