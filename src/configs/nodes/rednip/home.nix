{ pkgs, ... }:
{
  u.user.nixvim.langSupport = [
    "rust"
    "agda"
    "dafny"
    "c"
    "typst"
    "java"
    "yaml"
    "python"
    "html"
    "hs"
    "docker"
    "sql"
    "sh"
    "md"
    "nix"
    "lua"
    "plantuml"
    "zig"
    "idris"
    "ocaml"
  ];
  u.net.servo.enable = true;
  # opencode broken :(
  u.dev.slop.enable = true;
  u.dev.print3d.enable = true;
  u.social.mattermost.enable = false;
  services.kanshi.settings = [
    { output.criteria = "LVDS-1"; }
    {
      profile.name = "home";
      profile.outputs = [
        {
          criteria = "LVDS-1";
          status = "enable";
        }
        {
          criteria = "VGA-2";
          status = "enable";
        }
      ];
    }
    {
      profile.name = "undocked";
      profile.outputs = [
        {
          criteria = "LVDS-1";
          status = "enable";
        }
      ];
    }
  ];
}
